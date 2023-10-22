From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Sun, 22 Oct 2023 16:28:36 +0000
Message-ID: <259634.rc1367932910@nixpkgs.nixlore.dev>
In-Reply-To: <259634.patch.ae102bbaac9c@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.patch.ae102bbaac9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1367932910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owncloud-client/package.nix b/pkgs/by-name/ow/owncloud-client/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [
> +    sqlite
> +    libsecret
> +    qt6.qtbase
> +    qt6.qtsvg # Needed for the systray icon
> +    qt6Packages.qtkeychain
> +    libre-graph-api-cpp-qt-client
> +    kdsingleapplication # new dependency since v5.0.0

```suggestion
    kdsingleapplication
```
that is obvious from the git history, no need to comment
