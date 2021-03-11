From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 0.2.0.1504 -> 3.0.2.4552
Date: Thu, 11 Mar 2021 20:58:57 +0000
Message-ID: <115938.r610218823@nixpkgs.nixlore.dev>
In-Reply-To: <115938@nixpkgs.nixlore.dev>
References: <115938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115938#pullrequestreview-610218823
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks Darwin support unfortunately:
```
./result/bin/Radarr
A fatal error was encountered. The library 'libhostpolicy.dylib' required to execute the application was not found in '/nix/store/qq2adyldcdzcbllmhyqg4mvn21vmgwv7-radarr-3.0.2.4552/share/radarr-3.0.2.4552/'.
Failed to run as a self-contained app. If this should be a framework-dependent app, specify the appropriate framework in /nix/store/qq2adyldcdzcbllmhyqg4mvn21vmgwv7-radarr-3.0.2.4552/share/radarr-3.0.2.4552/Radarr.runtimeconfig.json.
```
The previous revision worked fine. Unsure how to resolve the issue though sorry.
