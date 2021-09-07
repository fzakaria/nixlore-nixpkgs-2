From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: Does not render `.rst` files
Date: Tue, 07 Sep 2021 20:07:54 +0000
Message-ID: <137021.c914590013@nixpkgs.nixlore.dev>
In-Reply-To: <137021@nixpkgs.nixlore.dev>
References: <137021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137021#issuecomment-914590013
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this just requires adding `pkgs.python3.withPackages(ps: [ps.docutils])` to `systemd.services.gitlab.path` but I have not tested it.
