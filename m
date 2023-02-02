From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Thu, 02 Feb 2023 14:48:23 +0000
Message-ID: <213522.rc1094630034@nixpkgs.nixlore.dev>
In-Reply-To: <213522@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1094630034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/go-lib/0001-fix-IsDir-for-symlink.patch b/pkgs/desktops/deepin/go-package/go-lib/0001-fix-IsDir-for-symlink.patch
> @@ -0,0 +1,30 @@
> [...]
> + 	// if is uri path, ensure it decoded
> + 	path = DecodeURI(path)
> +-	if IsSymlink(path) {
> +-		return symlinkIsDir(path)
> +-	}
> ++	// if IsSymlink(path) {
> ++	// 	return symlinkIsDir(path)
> ++	// }

```suggestion
```
