From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: protect created files
Date: Sat, 22 May 2021 18:31:33 +0000
Message-ID: <123941.c846446945@nixpkgs.nixlore.dev>
In-Reply-To: <123941@nixpkgs.nixlore.dev>
References: <123941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123941#issuecomment-846446945
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a separate, privileged prestart command that should cover this legacy situation.
