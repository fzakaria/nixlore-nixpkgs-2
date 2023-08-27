From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ytmusicapi: 1.1.1 -> 1.2.1
Date: Sun, 27 Aug 2023 07:54:05 +0000
Message-ID: <251670.c1694598513@nixpkgs.nixlore.dev>
In-Reply-To: <251670@nixpkgs.nixlore.dev>
References: <251670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251670#issuecomment-1694598513
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251670` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mopidy-ytmusic
- mopidy-ytmusic.dist

  11 packages built:

- libsForQt5.audiotube (plasma5Packages.audiotube)
- mopidy-youtube
- mopidy-youtube.dist
- python310Packages.ytmusicapi
- python310Packages.ytmusicapi.dist
- python311Packages.ytmusicapi
- python311Packages.ytmusicapi.dist
- spotdl
- spotdl.dist
- ytmdl
- ytmdl.dist
```bash
[...]
error: builder for '/nix/store/hchxrq51mlswpy13gh6lhfblymlck2xf-mopidy-ytmusic-0.3.8.drv' failed with exit code 1;
       last 10 log lines:
       > glibPreInstallPhase
       > installing
       > Executing pipInstallPhase
       > /build/mopidy_ytmusic-0.3.8/dist /build/mopidy_ytmusic-0.3.8
       > Processing ./mopidy_ytmusic-0.3.8-py3-none-any.whl
       > Requirement already satisfied: pytube<13.0.0,>=12.1.0 in /nix/store/0r85h3kp87wl25cqasb44qhl89i478qr-python3.10-pytube-12.1.2/lib/python3.10/site-packages (from mopidy-ytmusic==0.3.8) (12.1.2)
       > Requirement already satisfied: Mopidy<4,>=3 in /nix/store/3zklwlm3x178glc5apkfhw3nj4cx1hlg-mopidy-3.4.1/lib/python3.10/site-packages (from mopidy-ytmusic==0.3.8) (3.4.1)
       > ERROR: Could not find a version that satisfies the requirement ytmusicapi<0.30.0,>=0.22.0 (from mopidy-ytmusic) (from versions: none)
       > ERROR: No matching distribution found for ytmusicapi<0.30.0,>=0.22.0
       > 
       For full logs, run 'nix-store -l /nix/store/hchxrq51mlswpy13gh6lhfblymlck2xf-mopidy-ytmusic-0.3.8.drv'.
```
Known issue: https://github.com/OzymandiasTheGreat/mopidy-ytmusic/issues/68
