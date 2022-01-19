From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Wed, 19 Jan 2022 17:01:26 +0000
Message-ID: <155522.c1016672118@nixpkgs.nixlore.dev>
In-Reply-To: <155522@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#issuecomment-1016672118
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for automatically trimming a trailing `\n` in `singleLineStr` *if* it's the only `\n`. that would neatly fix the wireguard example, and `''`-quoted strings as well.
