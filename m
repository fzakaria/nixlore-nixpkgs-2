From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] streamdeck-ui: 2.0.6 -> 3.0.1
Date: Fri, 11 Aug 2023 12:04:10 +0000
Message-ID: <247618.rc1291259857@nixpkgs.nixlore.dev>
In-Reply-To: <247618.patch.44813a8a613c@nixpkgs.nixlore.dev>
References: <247618@nixpkgs.nixlore.dev> <247618.patch.44813a8a613c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618#discussion_r1291259857
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -3,45 +3,30 @@
> [...]
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "streamdeck-ui";
> -  version = "2.0.6";
> +  version = "3.0.1";
>  
>    src = fetchFromGitHub {
>      repo = pname;

```suggestion
    repo = "streamdeck-linux-gui";
```

Seems to has changed as well (https://github.com/streamdeck-linux-gui/streamdeck-linux-gui) wouldn't change the package-name
