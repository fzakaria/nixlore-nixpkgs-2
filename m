From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Sun, 16 Jul 2023 15:40:06 +0000
Message-ID: <243290.rc1264703932@nixpkgs.nixlore.dev>
In-Reply-To: <243290.rc1263048791@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.rc1263048791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1264703932
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, torchaudio
> +, tqdm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "speechbrain";
> +  version = "0.5.14";
> +

I came to a different conclusion in https://github.com/NixOS/nixpkgs/pull/240234#discussion_r1245021614.
