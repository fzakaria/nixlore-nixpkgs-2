From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-reattach: init at 1.3
Date: Sat, 12 Nov 2022 21:38:57 +0000
Message-ID: <178894.rc1020809298@nixpkgs.nixlore.dev>
In-Reply-To: <178894.patch.1fb092b81ef3@nixpkgs.nixlore.dev>
References: <178894@nixpkgs.nixlore.dev> <178894.patch.1fb092b81ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178894#discussion_r1020809298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "fabianishere";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1k77kxqszdwgrb50w7algj22pb4fy5b9649cjb08zq9fqrzxcbz7";
> +  };
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

```suggestion
```
set by cmake hook
