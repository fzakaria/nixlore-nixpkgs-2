From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pykka: 2.0.1 -> 2.0.3
Date: Sun, 27 Dec 2020 11:18:09 +0000
Message-ID: <107629.c751455226@nixpkgs.nixlore.dev>
In-Reply-To: <107629@nixpkgs.nixlore.dev>
References: <107629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107629#issuecomment-751455226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107629` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- mopidy-musicbox-webclient

  1 package failed to build:

- mopidy-spotify-tunigo

  12 packages built:

- mopidy-iris
- mopidy-local
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-somafm
- mopidy-soundcloud
- mopidy-tunein
- mopidy-youtube
- python37Packages.pykka
- python38Packages.pykka
- python39Packages.pykka

mopidy-spotify-tunigo:
```
  trying https://developer.spotify.com/download/libspotify/libspotify-12.1.51-Darwin-universal.zip                                                                                              % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current                                                                                                                                              Dload  Upload   Total   Spent    Left  Speed                                                                                                                 0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0                                                                                                              curl: (22) The requested URL returned error: 404                                                                                                                                            error: cannot download libspotify-12.1.51-Darwin-universal.zip from any mirror 
```
