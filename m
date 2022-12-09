From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 18:20:41 +0000
Message-ID: <175649.rc1044711175@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc1043269078@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc1043269078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1044711175
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ircd-hybrid/builder.sh b/nixos/modules/services/networking/ircd-hybrid/builder.sh
> @@ -1,3 +1,4 @@
> +if [ -e .attrs.sh ]; then source .attrs.sh; fi

with structuredAttrs all things are passed with .attrs.sh/.attrs.json and nothing is in env ( i have not confirmed this yet)
