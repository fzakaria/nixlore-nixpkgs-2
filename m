From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sat, 23 Apr 2022 01:20:06 +0000
Message-ID: <169447.c1107138977@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1107138977
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the debian and rpm package and mimiced the strcuture with the `lib` folder (as the dev suggested) and the symlinks but the symlink in `$out/bin/peazip` still doesn't work. Only the link target: `$out/lib/peazip/peazip`. I don't understand. It's exactly like the debian and rpm package. Yet the symlink doesn't work. (And the symlink is essential to launching it from the command line)
