From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 41.5.0.18815
Date: Tue, 01 Jun 2021 18:11:51 +0000
Message-ID: <122796.c852340555@nixpkgs.nixlore.dev>
In-Reply-To: <122796@nixpkgs.nixlore.dev>
References: <122796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122796#issuecomment-852340555
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The input method does not work inside the program.

GNOME or QT wrappers may solve this. Here's what `onlyoffice-bin` does:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/onlyoffice-bin/default.nix

The input method framework I use is Fcitx.

Update: The wrapper doesn't seem to make the input method work.
