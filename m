From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: move matrix services into their category
Date: Fri, 13 May 2022 08:26:06 +0000
Message-ID: <172819.c1125788147@nixpkgs.nixlore.dev>
In-Reply-To: <172819@nixpkgs.nixlore.dev>
References: <172819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172819#issuecomment-1125788147
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be a breaking change if the option name is to be shortened,
which should be desired since e.g. services.matrix-synapse is redundant
as there is only one synapse service; the same for conduit.
