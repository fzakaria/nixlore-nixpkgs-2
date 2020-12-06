From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 22:04:43 +0000
Message-ID: <105846.rc537133872@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.cff660c975a8@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.cff660c975a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r537133872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbmuxd/default.nix b/pkgs/tools/misc/usbmuxd/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "libimobiledevice";
>      repo = pname;
> -    rev = "9af2b12552693a47601347e1eafc1e94132d727e";
> -    sha256 = "0w8mf2wfpqijg882vhb8xarlp6zja23xf0b59z5zi774pnpjbqvj";
> +    rev = "1.1.1";

```suggestion
    rev = version;
```
