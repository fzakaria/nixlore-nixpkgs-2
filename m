From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ktouch graphical glitches
Date: Fri, 04 Sep 2020 13:45:35 +0000
Message-ID: <89430.c687155360@nixpkgs.nixlore.dev>
In-Reply-To: <89430@nixpkgs.nixlore.dev>
References: <89430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89430#issuecomment-687155360
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this might be a case of QtQuick impurities having slipped in again

Unfortunately, it's not "slipping in", Qt is impure by design. There's nothing I can do to make it "pure" in the Nix sense without breaking the core functionality.

@schmittlauch If you can't reproduce it on Plasma, I suspect it is a missing dependency, which happens to be installed under Plasma.
