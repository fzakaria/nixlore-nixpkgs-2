From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysimplegui: mark broken on darwin
Date: Thu, 11 May 2023 06:00:55 +0000
Message-ID: <231194.r1421807308@nixpkgs.nixlore.dev>
In-Reply-To: <231194@nixpkgs.nixlore.dev>
References: <231194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231194#pullrequestreview-1421807308
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`pythonPackages` is an alias for `python2.pkgs`, which probably isn't what you meant. You'll want `python310Packages` instead for now.
