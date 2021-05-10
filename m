From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earthly: init at 0.5.11
Date: Mon, 10 May 2021 15:45:21 +0000
Message-ID: <121524.rc629471386@nixpkgs.nixlore.dev>
In-Reply-To: <121524.patch.a669f2a0e447@nixpkgs.nixlore.dev>
References: <121524@nixpkgs.nixlore.dev> <121524.patch.a669f2a0e447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121524#discussion_r629471386
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/earthly/default.nix b/pkgs/development/tools/earthly/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Build automation for the container era";
> +    homepage = "https://earthly.dev/";
> +    changelog = "https://github.com/earthly/earthly/releases/tag/v${version}";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ Mdsp9070 ];

This need to be `mdsp` the same as in `maintainer-list.nix`.
