From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roc-toolkit: init at master
Date: Thu, 23 Sep 2021 02:23:27 +0000
Message-ID: <139054.rc714430531@nixpkgs.nixlore.dev>
In-Reply-To: <139054.patch.9cfc320df4b0@nixpkgs.nixlore.dev>
References: <139054@nixpkgs.nixlore.dev> <139054.patch.9cfc320df4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139054#discussion_r714430531
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roc-toolkit/default.nix b/pkgs/applications/audio/roc-toolkit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "roc-streaming";
> +    repo = "roc-toolkit";
> +    rev = "c89687330bfce6f4dce79826f7a235b581f2b49d";
> +    sha256 = "1j2gqfpsh0hrwrwvanv6b893b9pds93rv7bl7am2050j3jqmfjrw";
> +  };
> +
> +  prefixKey = "--prefix=";

This is the default, you shouldn't to set this explicitly
