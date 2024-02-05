From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync: sync does not work due to problem regarding /etc/mtab
Date: Mon, 05 Feb 2024 17:45:12 +0000
Message-ID: <258359.c1927580017@nixpkgs.nixlore.dev>
In-Reply-To: <258359@nixpkgs.nixlore.dev>
References: <258359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258359#issuecomment-1927580017
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hellwolf I've been meaning to give easier access to this sort of thing but haven't found the time to do so.

You should be able to simply replace the `runScript` with `bash` and then run your wrapper manually for debugging purposes. See `steam-run` for inspiration; I intended to emulate that experience.
