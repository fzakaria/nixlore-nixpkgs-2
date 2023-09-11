From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Webcord turns blank after a few seconds of use
Date: Mon, 11 Sep 2023 16:50:36 +0000
Message-ID: <254539.c1714248390@nixpkgs.nixlore.dev>
In-Reply-To: <254539@nixpkgs.nixlore.dev>
References: <254539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254539#issuecomment-1714248390
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can reproduce this. This is a known upstream bug in Electron, and it has already been reported on both [webcord](https://github.com/SpacingBat3/WebCord/issues/452) and [electron](https://github.com/electron/electron/issues/39515) repos. The only workaround for now is to revert back to Electron 25 (for example the [AUR package](https://aur.archlinux.org/packages/webcord) over on Arch has already done this).

I suggest that the webcord package should revert back to electron 25 until electron 27 comes out (which seems to not have this problem anymore).

EDIT: Created Pull Request that reverts back to electron_25
