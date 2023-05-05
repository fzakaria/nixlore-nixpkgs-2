From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmove: init at 1.2
Date: Fri, 05 May 2023 10:49:36 +0000
Message-ID: <229453.rc1185953057@nixpkgs.nixlore.dev>
In-Reply-To: <229453.patch.9839666856f3@nixpkgs.nixlore.dev>
References: <229453@nixpkgs.nixlore.dev> <229453.patch.9839666856f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229453#discussion_r1185953057
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/proxmove/default.nix b/pkgs/tools/admin/proxmove/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "proxmove";
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ossobv";
> +    repo = "proxmove";
> +    rev = "v${version}";
> +    sha256 = "sha256-8xzsmQsogoMrdpf8+mVZRWPGQt9BO0dBT0aKt7ygUe4=";

```suggestion
    hash = "sha256-8xzsmQsogoMrdpf8+mVZRWPGQt9BO0dBT0aKt7ygUe4=";
```
