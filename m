From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack-term: update from 0.5.0 to latest master
Date: Sat, 21 Oct 2023 14:40:54 +0000
Message-ID: <260123.rc1367739876@nixpkgs.nixlore.dev>
In-Reply-To: <260123.patch.883eeeffc8ae@nixpkgs.nixlore.dev>
References: <260123@nixpkgs.nixlore.dev> <260123.patch.883eeeffc8ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260123#discussion_r1367739876
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack-term/default.nix b/pkgs/applications/networking/instant-messengers/slack-term/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildGoModule rec {
>    pname = "slack-term";
> -  version = "0.5.0";
> +  version = "0.5.0-master";

```suggestion
  version = "unstable-2020-05-05";
```
