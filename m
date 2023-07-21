From: "fd" <fd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: install shell completions and drop `openssl`
Date: Fri, 21 Jul 2023 15:53:06 +0000
Message-ID: <244607.r1541416179@nixpkgs.nixlore.dev>
In-Reply-To: <244607@nixpkgs.nixlore.dev>
References: <244607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244607#pullrequestreview-1541416179
X-GitHub-Login: fd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Also tested this on an old `x86_64-darwin`. I sort of expected `Security.framework` to be unused now but `otool -L` still reports it as a dependency. I must say it has been a while since I actually used a darwin machine.

Reviewed-by: fd <fd@users.noreply.github.com>
