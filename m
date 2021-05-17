From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvd: init at 0.1.1
Date: Mon, 17 May 2021 06:19:34 +0000
Message-ID: <123310.rc633249181@nixpkgs.nixlore.dev>
In-Reply-To: <123310.patch.7ceeca96d399@nixpkgs.nixlore.dev>
References: <123310@nixpkgs.nixlore.dev> <123310.patch.7ceeca96d399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123310#discussion_r633249181
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nvd/default.nix b/pkgs/tools/package-management/nvd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "nvd";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "khumba";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
