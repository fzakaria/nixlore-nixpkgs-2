From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup unit fails if borg issues any warnings
Date: Sat, 25 Jun 2022 22:10:37 +0000
Message-ID: <177733.c1166369715@nixpkgs.nixlore.dev>
In-Reply-To: <177733@nixpkgs.nixlore.dev>
References: <177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177733#issuecomment-1166369715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the scripts in favor of ExecStartPre and ExitStopPost like proposed in #120571 would help with actually running hooks even if things exit uncleanly.
