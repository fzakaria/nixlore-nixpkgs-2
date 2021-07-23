From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Fri, 23 Jul 2021 17:03:08 +0000
Message-ID: <128440.rc675710175@nixpkgs.nixlore.dev>
In-Reply-To: <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev> <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#discussion_r675710175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/blueprint-freespeech/ricochet-refresh/releases/download/v${version}-release/ricochet-refresh-${version}-linux-x86_64.tar.gz";
> +    sha256 = "32eca517e0d20e5b427c6d9beafa4f18373b7417907c89e01beebe3934caf32e";
> +  };
> +
> +  desktopItems = [ (makeDesktopItem {
> +      name = "ricochet-refresh";

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "ricochet-refresh";
```
