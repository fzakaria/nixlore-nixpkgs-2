From: "dimo414" <dimo414@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt: init at version 0.6.1
Date: Sun, 02 Apr 2023 21:40:07 +0000
Message-ID: <218803.rc1155379071@nixpkgs.nixlore.dev>
In-Reply-To: <218803.rc1120056335@nixpkgs.nixlore.dev>
References: <218803@nixpkgs.nixlore.dev> <218803.rc1120056335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218803#discussion_r1155379071
X-GitHub-Login: dimo414
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkt/default.nix b/pkgs/tools/misc/bkt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  pname = "bkt";
> +  version = "0.5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "dimo414";
> +    repo = pname;
> +    rev = "4b2e3b47e9ca4fdcdc82a01e5ec733a389f81e13";

0.6.0 is now out which should not have this issue.
