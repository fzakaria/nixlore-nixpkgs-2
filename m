From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove some dead packages
Date: Sun, 06 Feb 2022 23:12:33 +0000
Message-ID: <158412.rc800246718@nixpkgs.nixlore.dev>
In-Reply-To: <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
References: <158412@nixpkgs.nixlore.dev> <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158412#discussion_r800246718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -205,6 +205,8 @@ mapAliases ({
>    debugedit-unstable = debugedit; # added 2021-11-22
>    deepin = throw "deepin was a work in progress and it has been canceled and removed https://github.com/NixOS/nixpkgs/issues/94870"; # added 2020-08-31
>    deepspeech = throw "deepspeech was removed in favor of stt. https://github.com/NixOS/nixpkgs/issues/119496"; # added 2021-05-05
> +  deis = throw "deis was removed ; the service does not exist anymore"; # added 2022-02-06
> +  deisctl = throw "deisctl was removed ; the service does not exist anymore"; # added 2022-02-06

```suggestion
  deis = throw "deis has been removed because the service does not exist anymore"; # added 2022-02-06
  deisctl = throw "deisctl has been removed because the service does not exist anymore"; # added 2022-02-06
```
