From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I think the License on faac should be changed
Date: Mon, 11 Apr 2022 10:44:57 +0000
Message-ID: <168258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168258
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hear me out: FAAC is an MP3(MP4?) encoding library from around 1997 (based on the license) according to https://github.com/knik0/faac

It used to be very patent encumbered, hence the text stating that patent royalties may be required for derivative works, despite the software itself being LGPL. That's all fine, except that in 2017 Fraunhofer, the patent holder, decided to not renew their patents, allowing them to lapse and become invalid. https://www.theregister.com/2017/05/16/mp3_dies_nobody_noticed/

As such, I do believe that the license [here](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/libraries/faac/default.nix#L33) should be updated to reflect that new reality.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168258
