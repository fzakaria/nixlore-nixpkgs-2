From: "skandix" <skandix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: clicking links does not open them in browser
Date: Sat, 24 Apr 2021 19:21:18 +0000
Message-ID: <108995.c826141238@nixpkgs.nixlore.dev>
In-Reply-To: <108995@nixpkgs.nixlore.dev>
References: <108995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108995#issuecomment-826141238
X-GitHub-Login: skandix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After i rebooted it wouldn't work, but I started discord and outputed all errors to a file and saw this error.
Seems like it's missing the nss libary.
```
Couldn't load XPCOM.
XPCOMGlueLoad error for file /nix/store/wl0q8dbgy21sqiyh49dfw79jims66371-firefox-88.0/lib/firefox/libxul.so:
/nix/store/bli00bnggzsir939wzy6b0jr2myw2qvd-nss-3.56/lib/libnss3.so: version `NSS_3.58' not found (required by /nix/store/wl0q8dbgy21sqiyh49dfw79jims66371-firefox-88.0/lib/firefox/libxul.so)
Couldn't load XPCOM.
xdg-open: no method available for opening 'https://github.com/readme/nasa-ingenuity-helicopter'
```
