From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Sun, 22 Jan 2023 21:32:28 +0000
Message-ID: <181787.rc1083548239@nixpkgs.nixlore.dev>
In-Reply-To: <181787.patch.4e9c02bcc709@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.patch.4e9c02bcc709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1083548239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/watchman/default.nix b/pkgs/development/tools/watchman/default.nix
> @@ -1,47 +1,90 @@
> [...]
>      "--with-pcre=yes"
> -
> -    # For security considerations re: --disable-statedir, see:
> -    # https://github.com/facebook/watchman/issues/178
> -    "--disable-statedir"
>    ];
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```
Also can we reduce the scope of selected files easily?
