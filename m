From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: init at 4.0.0
Date: Thu, 23 Jun 2022 16:58:09 +0000
Message-ID: <178758.rc905262211@nixpkgs.nixlore.dev>
In-Reply-To: <178758.patch.269f5c7ea050@nixpkgs.nixlore.dev>
References: <178758@nixpkgs.nixlore.dev> <178758.patch.269f5c7ea050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178758#discussion_r905262211
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35628,4 +35628,6 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  tidal-hifi = callPackage ../applications/audio/tidal-hifi { };

```suggestion
  tidal-hifi = callPackage ../applications/audio/tidal-hifi { };
```


Please don't put new entries at the bottom of the file. You can grep for the first couple of letters of tidalto see where it should belong. Ideally alphabetically sorted
