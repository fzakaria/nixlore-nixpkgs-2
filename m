From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listmonk: init at 2.2.0
Date: Sat, 06 Aug 2022 17:36:13 +0000
Message-ID: <185320.rc939554530@nixpkgs.nixlore.dev>
In-Reply-To: <185320.patch.e37d2a63c4f7@nixpkgs.nixlore.dev>
References: <185320@nixpkgs.nixlore.dev> <185320.patch.e37d2a63c4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185320#discussion_r939554530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/stuffbin/default.nix b/pkgs/tools/filesystems/stuffbin/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +
> +  src = fetchFromGitHub {
> +    owner = "knadh";
> +    repo = "stuffbin";
> +    rev = "v${version}";
> +    sha256 = "sha256-M72xNh7bKUMLzA+M8bJB++kJ5KCrkboQm1v8BasP3Yo=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "knadh";
    repo = "stuffbin";
    rev = "v${version}";
    sha256 = "sha256-M72xNh7bKUMLzA+M8bJB++kJ5KCrkboQm1v8BasP3Yo=";
  };

  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
```
