From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Firefox libs to beginning of LD_LIBRARY_PATH
Date: Tue, 19 Jul 2022 07:20:45 +0000
Message-ID: <119434.c1188691821@nixpkgs.nixlore.dev>
In-Reply-To: <119434@nixpkgs.nixlore.dev>
References: <119434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119434#issuecomment-1188691821
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is
```
XPCOMGlueLoad error for file /nix/store/zpp192h1ggsi6c7m6gv59vhjbx6bciy8-firefox-102.0.1/lib/firefox/libxul.so:
/nix/store/dijpsp0sw2hrg1hn5gkmkqqn1anr69nw-nss-3.68.4/lib/libnss3.so: version `NSS_3.79' not found (required by /nix/store/zpp192h1ggsi6c7m6gv59vhjbx6bciy8-firefox-102.0.1/lib/firefox/libxul.so)
Couldn't load XPCOM.
```

That's the path to `nss`, while `nss_latest` is 3.80.
