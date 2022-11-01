From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] wxGTK30-gtk2: migrate most packages to wxGTK{32,30-gtk3}
Date: Tue, 01 Nov 2022 07:25:54 +0000
Message-ID: <198552.c1298126681@nixpkgs.nixlore.dev>
In-Reply-To: <198552@nixpkgs.nixlore.dev>
References: <198552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198552#issuecomment-1298126681
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mgttlinger Removed the Perl commit. However, I don't have `springLobby` failing on my side. Could you please test again?

Yes, sadly it still fails:
```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/198552

1 package failed to build:
springLobby

14 packages built:
boinc dolphin-emu electricsheep fityk flamerobin lenmus lutris lutris-free odamex pwsafe sooperlooper urbackup-client xchm xylib
```

I'm using `nixpkgs-review` to review this.
