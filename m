From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: make kpackage able to resolve dependencies
Date: Sat, 14 Jan 2023 21:23:29 +0000
Message-ID: <198287.c1382921688@nixpkgs.nixlore.dev>
In-Reply-To: <198287@nixpkgs.nixlore.dev>
References: <198287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198287#issuecomment-1382921688
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(random tester here)

I applied this commit to my nixos-22.11 branch.  **Without** it, I get a similar error when trying to install a global theme:

```
Installation of /tmp/djDPBX-com.github.vinceliuice.Layan.tar.xz failed: Could not install dependency: 'kns://colorschemes.knsrc/api.kde-look.org/1325239'
```

With the patch, the theme installs successfully and appears to work fine.  (Well, the "Layan" theme installs and works fine.  The "Layan-light" one crashed my panel with some kdbus error.)
