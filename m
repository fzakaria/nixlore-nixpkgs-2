From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastavro: init at 1.4.4
Date: Tue, 14 Sep 2021 22:58:33 +0000
Message-ID: <137685.c919568944@nixpkgs.nixlore.dev>
In-Reply-To: <137685@nixpkgs.nixlore.dev>
References: <137685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137685#issuecomment-919568944
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah `test_main_cli.py` is doing some really weird stuff - calling the cli from the source directory, not the installed version.

Very weird indeed... I disabled that test file in https://github.com/NixOS/nixpkgs/pull/137685/commits/1cbd5cff283e05b1666e4d04f062c04b6a065c5e and opened https://github.com/fastavro/fastavro/issues/558 upstream.
