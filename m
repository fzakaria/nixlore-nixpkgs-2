From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: 0.0.15.1 -> 0.1.2
Date: Tue, 06 Jul 2021 11:10:19 +0000
Message-ID: <129170.rc664459667@nixpkgs.nixlore.dev>
In-Reply-To: <129170.rc663400969@nixpkgs.nixlore.dev>
References: <129170@nixpkgs.nixlore.dev> <129170.rc663400969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129170#discussion_r664459667
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gruut-ipa/default.nix b/pkgs/development/python-modules/gruut-ipa/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "gruut-ipa";
> +  version = "0.9.2";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "rhasspy";
> +    repo = pname;
> +    rev = "df74f7dff562d868ad8088b7251f9e7206271d37";

https://github.com/rhasspy/gruut-ipa/issues/3
