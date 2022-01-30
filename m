From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sun, 30 Jan 2022 00:20:06 +0000
Message-ID: <123954.rc795107329@nixpkgs.nixlore.dev>
In-Reply-To: <123954.rc795106569@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.rc795106569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r795107329
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    src = requireFile {
> +      name = "${name}.zip";
> +      url =
> +        "https://www.steinberg.net/sdk_downloads/vstsdk366_27_06_2016_build_61.zip";
> +      sha256 = "05gsr13bpi2hhp34rvhllsvmn44rqvmjdpg9fsgfzgylfkz0kiki";
> +    };
> +    nativeBuildInputs = [ unzip ];
> +    installPhase = "cp -r . $out";

What do you mean?
