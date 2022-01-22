From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Sat, 22 Jan 2022 15:07:46 +0000
Message-ID: <142034.c1019288254@nixpkgs.nixlore.dev>
In-Reply-To: <142034@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#issuecomment-1019288254
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek What I did to test was:
`cd` into a directory in which the game files will be written
`nix shell github:alyaeanyx/nixpkgs/snis#snis`
`snis_launcher`
In the terminal, select Option 1, then 2, 3, and 4 (always taking the defaults). Then, a GUI window showing a 3D spaceship should pop up.

Would you mind sharing error logs/etc.?
