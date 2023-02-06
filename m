From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin4 crashes on launch
Date: Mon, 06 Feb 2023 08:35:41 +0000
Message-ID: <214892.c1418702555@nixpkgs.nixlore.dev>
In-Reply-To: <214892@nixpkgs.nixlore.dev>
References: <214892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214892#issuecomment-1418702555
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you create the directory mentioned `/var/lib/pgadmin`?
This is necessary for the app to work.
If you run in desktop Mode, it uses the homedir.

Are you on NixOS? Then you should really use the NixOSmodule
