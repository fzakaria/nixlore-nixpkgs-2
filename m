From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam / gtk+3 broken on master
Date: Tue, 06 Apr 2021 16:40:04 +0000
Message-ID: <118155.c814266162@nixpkgs.nixlore.dev>
In-Reply-To: <118155@nixpkgs.nixlore.dev>
References: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155#issuecomment-814266162
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand it now, #118365 exhibits the same test failure as above with tracker 3.1.1, without reverting 9d03ff5.
In my opinion this is an upstream bug (https://gitlab.gnome.org/GNOME/tracker/-/issues/292).
So I think the best option is to go to the new version and disable the two failing tests (if you disable this one there is another one that fails), as I also mentioned in the PR.
