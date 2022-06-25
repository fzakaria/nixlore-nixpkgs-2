From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup unit fails if borg issues any warnings
Date: Sat, 25 Jun 2022 22:17:53 +0000
Message-ID: <177733.c1166370639@nixpkgs.nixlore.dev>
In-Reply-To: <177733@nixpkgs.nixlore.dev>
References: <177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177733#issuecomment-1166370639
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to do that we'd have to generate the archive name in StartPre and somehow convey it to the other commands—is that even *possible* without using state files?
