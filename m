From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpt: init at v0.31.0
Date: Sun, 19 Jul 2020 08:48:21 +0000
Message-ID: <93330.rc456881085@nixpkgs.nixlore.dev>
In-Reply-To: <93330.patch.4920e2e5ad21@nixpkgs.nixlore.dev>
References: <93330@nixpkgs.nixlore.dev> <93330.patch.4920e2e5ad21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93330#discussion_r456881085
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kpt/default.nix b/pkgs/applications/networking/cluster/kpt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  modSha256 = "0y9s06qwh3g6a0x0mjxz5albkrnv1bvp3qrqw95hvmkrhh1073hc";
> +
> +  postFixup = ''
> +    rm $out/bin/{mdtogo,formula}
> +  '';
> +
> +  meta = with lib; {
> +    description = "kpt is a toolkit to help you manage, manipulate, customize, and apply Kubernetes Resource configuration data files.";

This is a bit long. Also, see the contribution guidelines. The description should not start with the name of the package nor end with a period.

```suggestion
    description = "A toolkit to help you manage and apply Kubernetes Resource configuration data files";
```
