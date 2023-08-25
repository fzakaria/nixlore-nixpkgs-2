From: "ARizzo35" <ARizzo35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-wifi-hotspot: remove TKIP usage in create_ap
Date: Fri, 25 Aug 2023 16:51:17 +0000
Message-ID: <251191.c1693662941@nixpkgs.nixlore.dev>
In-Reply-To: <251191@nixpkgs.nixlore.dev>
References: <251191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251191#issuecomment-1693662941
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: URL literals are disabled

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix:58:13:

           57|     (fetchpatch {
           58|       url = https://github.com/lakinduakash/linux-wifi-hotspot/commit/32fdb2bf2d3a34847270598682dec57cc3caf424.patch;
             |             ^
           59|       hash = "sha256-HUuJLOk7luQQ6xU5XKfGlV+YtLfYnFx2P6ZJF/1M7VE=";
```
@oddlama it looks like URL literals are disabled...should I add the patch as a file instead?
