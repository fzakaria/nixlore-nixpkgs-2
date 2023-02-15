From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-multiple-choice seems broken
Date: Wed, 15 Feb 2023 20:28:48 +0000
Message-ID: <214724.c1431988364@nixpkgs.nixlore.dev>
In-Reply-To: <214724@nixpkgs.nixlore.dev>
References: <214724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214724#issuecomment-1431988364
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rgrunbla #216508 reverted the "fix" to that issue, because it broke everything else (my fault). For the time being you need to make sure there's no `/lib` on your system for AMC to work.
