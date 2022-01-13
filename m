From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3{8,10}Packages.eventlet broken
Date: Thu, 13 Jan 2022 12:29:49 +0000
Message-ID: <154879.c1012093468@nixpkgs.nixlore.dev>
In-Reply-To: <154879@nixpkgs.nixlore.dev>
References: <154879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154879#issuecomment-1012093468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably fails because of the hacky preCheck https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/eventlet/default.nix#L32-L38
