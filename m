From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastavro: init at 1.4.4
Date: Tue, 14 Sep 2021 19:47:17 +0000
Message-ID: <137685.c919462736@nixpkgs.nixlore.dev>
In-Reply-To: <137685@nixpkgs.nixlore.dev>
References: <137685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137685#issuecomment-919462736
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah `test_main_cli.py` is doing some really weird stuff - calling the cli from the source directory, not the installed version.
