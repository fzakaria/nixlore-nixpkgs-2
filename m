From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: stop reading nixpkgs.config.firefox.enableEUWebID
Date: Tue, 18 Jul 2023 11:30:29 +0000
Message-ID: <244137.c1640044238@nixpkgs.nixlore.dev>
In-Reply-To: <244137@nixpkgs.nixlore.dev>
References: <244137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244137#issuecomment-1640044238
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes
```
building '/nix/store/wzqq8lcj5wci7vswl7swa49s6wyayaww-firefox-115.0.2.drv'...
ln: failed to create symbolic link '/nix/store/06v33rchncj66dkrxkmc6kr2jh8g5hbr-firefox-115.0.2/lib/mozilla/native-messaging-hosts/eu.webeid.json': File exists
note: keeping build directory '/tmp/nix-build-firefox-115.0.2.drv-1'
```
when configuring the system as per https://nixos.wiki/wiki/Web_eID.
Firefox then works with the https://web-eid.eu demo.
