From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: 11.1.0.9615 -> 11.1.0.11664
Date: Sat, 25 Jun 2022 10:49:05 +0000
Message-ID: <178289.c1166254817@nixpkgs.nixlore.dev>
In-Reply-To: <178289@nixpkgs.nixlore.dev>
References: <178289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178289#issuecomment-1166254817
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.  it seems not necessary to replace `unvendoredLibraries` if we use autoPatchelfHook
    - if don‘t use  autoPatchelfHook， wps won't start
2.  override steam-run doesn't seem to be needed
    - libcef.so(SkinCenter in wps) will crash if don't use steam-run (buildFHSEnv also does not work)
