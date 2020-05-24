From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 13:07:39 +0000
Message-ID: <88767.rc429634890@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429634890
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pname = "phoc";
> +  version = "0.1.7";
> +
> +  src = fetchFromGitLab {
> +    domain = "source.puri.sm";
> +    owner = "Librem5";
> +    repo = pname;
> +    rev = "3d68b091d0075bd549f6fbb84d6c152f01a2354e";

It is preferred to use a tag `rev = "v${version}"` when available. It will make updating easier in the future.
