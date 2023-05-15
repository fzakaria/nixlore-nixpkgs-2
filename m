From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Mon, 15 May 2023 11:10:23 +0000
Message-ID: <231989.c1547656303@nixpkgs.nixlore.dev>
In-Reply-To: <231989@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#issuecomment-1547656303
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @EvilMav hi, can you explain how are you testing this ? nothing in nixpkgs is importing `gpib-ctypes`

I haven't yet tried testing, just eyeballing the code. It was actually on my TODO list for today to package for lab use ^^
It can be used optionally e.g. by `pyvisa-py` to access GPIB devices, so it should probably also go into `optional-dependencies` there.
