From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: unwrap executable name for resource name
Date: Sun, 03 Oct 2021 16:55:44 +0000
Message-ID: <139459.rc720856206@nixpkgs.nixlore.dev>
In-Reply-To: <139459.patch.60679c15e319@nixpkgs.nixlore.dev>
References: <139459@nixpkgs.nixlore.dev> <139459.patch.60679c15e319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139459#discussion_r720856206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch b/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
> @@ -8,22 +8,32 @@ Because it's completely bypassing argv0! This looks at the executable
>  file in-use according to the kernel!
> 
>  Wrappers cannot affect the `/proc/.../exe` symlink!
> +
> +Co-authored-by: Yaroslav Bolyukin <iam@lach.pw>
>  ---

```suggestion
```
