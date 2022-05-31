From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx-sso: add environmentfile config load
Date: Tue, 31 May 2022 09:33:35 +0000
Message-ID: <98001.c1141901888@nixpkgs.nixlore.dev>
In-Reply-To: <98001@nixpkgs.nixlore.dev>
References: <98001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98001#issuecomment-1141901888
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this could use some form of warning that these secrets will end up in the Nix store? I'm not sure whether that's done for modules with similar options but it is a gotcha most people run into at some point. Better safe than sorry?
