From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toastify: init at 0.5.2
Date: Tue, 02 May 2023 23:36:26 +0000
Message-ID: <229534.rc1183135982@nixpkgs.nixlore.dev>
In-Reply-To: <229534.patch.2c8c9a20f2e2@nixpkgs.nixlore.dev>
References: <229534@nixpkgs.nixlore.dev> <229534.patch.2c8c9a20f2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229534#discussion_r1183135982
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toastify/default.nix b/pkgs/tools/misc/toastify/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "sha256-fCwxFdpwtG83xw3DDt9rlnbY8V3eKemRFK/6E1Bhm4c=";
> +  };
> +
> +  cargoHash = "sha256-ecc3z0T82pYR9gSYZYxRYhse9IroydPOAtRgDWqHTbo=";
> +
> +  meta = with lib; {
> +    description = "A commandline tool that shows desktop notifications using notify-rust";
> +    homepage = "https://github.com/hoodie/toastify";

unrelated change, this is just nice for tooling like nix-update and nixpkgs-update to generate more informative messages

```suggestion
    homepage = "https://github.com/hoodie/toastify";
    changelog = "https://github.com/hoodie/toastify/blob/${src.rev}/CHANGELOG.md";
```
