From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Fri, 04 Sep 2020 17:42:27 +0000
Message-ID: <96005.c687290205@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-687290205
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaah, good catch. One way around this, though awful (:sweat_smile:), is to require a function like `compressor = pkgs: "${lib.getBin pkgs.xz}/bin/xz";`… Maybe a decent middle ground would be providing these strings as handy defaults, with the function as an "escape hatch"? This is very much a matter of opinion and I'm not sure what mine is yet.
