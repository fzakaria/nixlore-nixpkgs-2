From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebengine: link to pulseaudio
Date: Thu, 10 Aug 2023 12:20:38 +0000
Message-ID: <247726.c1673114236@nixpkgs.nixlore.dev>
In-Reply-To: <247726@nixpkgs.nixlore.dev>
References: <247726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247726#issuecomment-1673114236
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just combine all the changes into one patch? I don't see why we would want to patch one file and cat another.

Those are in two different derivations, so it would be another patch. Honestly I got really confused how QT 5 is packaged, as there is an extra layer of indirection between the module definition and the final [version specific derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.15/default.nix#L280) where the patches reside.

Happy to add a patch there as well, but I wasn't comfortable to do so initially.
