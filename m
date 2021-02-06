From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pixelmatch: init at 0.2.2
Date: Sat, 06 Feb 2021 09:23:44 +0000
Message-ID: <111958.rc571391489@nixpkgs.nixlore.dev>
In-Reply-To: <111958.rc570582997@nixpkgs.nixlore.dev>
References: <111958@nixpkgs.nixlore.dev> <111958.rc570582997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111958#discussion_r571391489
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    url = "https://github.com/whtsky/pixelmatch-py";
> +    rev = "v${version}";
> +    sha256 = "1lb80lz6pi014hf7a49fys1b3j89jz4i8ghpjk83fqp0sf25w2p9";
> +    fetchLFS = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

[0.2.2](https://github.com/whtsky/pixelmatch-py/releases/tag/v0.2.2) was release.
