From: "bnhrkn" <bnhrkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwg-look: init at 0.1.2
Date: Thu, 28 Apr 2022 23:36:57 +0000
Message-ID: <169251.c1112748781@nixpkgs.nixlore.dev>
In-Reply-To: <169251@nixpkgs.nixlore.dev>
References: <169251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169251#issuecomment-1112748781
X-GitHub-Login: bnhrkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further testing, the application fails because it can't write to `~/.config/gtk-3.0/settings.ini` which is a symlink into the nix store. Not sure how to go about fixing that problem.
