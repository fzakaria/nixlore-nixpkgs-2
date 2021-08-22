From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: barman cron tries to run barman wrapper script with python
Date: Sun, 22 Aug 2021 15:04:58 +0000
Message-ID: <135238.c903282566@nixpkgs.nixlore.dev>
In-Reply-To: <135238@nixpkgs.nixlore.dev>
References: <135238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135238#issuecomment-903282566
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this "feature" is intended to use the correct python executable (and nix already handles this properly), i propose to patch de file command_wrapper.py:1012 and remove the sys.executable from the command line.
