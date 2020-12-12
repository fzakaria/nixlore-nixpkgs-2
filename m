From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ExecStartPre can only be overridden, not modified
Date: Sat, 12 Dec 2020 21:01:42 +0000
Message-ID: <106307.c743866580@nixpkgs.nixlore.dev>
In-Reply-To: <106307@nixpkgs.nixlore.dev>
References: <106307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106307#issuecomment-743866580
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://unix.stackexchange.com/a/500267/135796 . In Nix I'd guess that you should set it to `null`? or an empty string?
