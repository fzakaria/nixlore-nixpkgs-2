From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sat, 31 Dec 2022 13:17:20 +0000
Message-ID: <206559.c1368214651@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1368214651
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked through the rest of nixpkgs and it appears that `patchelf`-ing `crashpad_handler` is common

Besides packages based on precompiled binaries, I found this happening only on Chromium. I still think it'd be preferred to avoid this. Upstream's patch is satisfying IMO.

> There are some errors during the build, `flac` should be added to the build inputs. Also `ninja` can be added to the native build inputs to slightly improve compilation speed.

Thanks for the suggestions, I added them.

Sorry all for the ~3 days delay, I was very busy. I think this PR is ready now.
