From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sun, 20 Nov 2022 00:21:54 +0000
Message-ID: <197188.c1320999083@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320999083
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling service fixes the issue on my NixOS laptop. I used to use `NO_AT_BRIDGE=1` to supress the missing accessibility bridge errors various gnome apps spewed to cli when running, seemes like it doesn't work anymore in Gnome 43. Got renamed(?)
