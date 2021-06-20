From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.dracula: unstable-2021-02-18 -> unstable-2021-06-20
Date: Sun, 20 Jun 2021 19:37:24 +0000
Message-ID: <127591.rc654979305@nixpkgs.nixlore.dev>
In-Reply-To: <127591.patch.b9798c4fee0e@nixpkgs.nixlore.dev>
References: <127591@nixpkgs.nixlore.dev> <127591.patch.b9798c4fee0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127591#discussion_r654979305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -127,12 +127,12 @@ in rec {
>  
>    dracula = mkTmuxPlugin rec {
>      pluginName = "dracula";
> -    version = "unstable-2021-02-18";
> +    version = "unstable-2021-06-20";
>      src = fetchFromGitHub {
> -      owner = "dracula";
> +      owner = pluginName;

```suggestion
      owner = "dracula";
```
