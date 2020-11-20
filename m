From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kicad does not appear in the GNOME 3 application menu
Date: Fri, 20 Nov 2020 13:00:31 +0000
Message-ID: <104381.c731156398@nixpkgs.nixlore.dev>
In-Reply-To: <104381@nixpkgs.nixlore.dev>
References: <104381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104381#issuecomment-731156398
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as i don't use a desktop environment, i never got around to linking through the `${base}/share/applications/*.desktop` files
this would probably be done by #88923 implicitly if i ever got around to finishing that...

i think if you can try installing that PR (maybe rebase onto current nixos-unstable to avoid rebuilding the base) it should work, but i'm not currently set up to try that
