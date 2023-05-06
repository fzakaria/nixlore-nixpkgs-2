From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib: hash triggers after converting them to string in systemd-lib
Date: Sat, 06 May 2023 23:56:51 +0000
Message-ID: <230316.c1537247039@nixpkgs.nixlore.dev>
In-Reply-To: <230316@nixpkgs.nixlore.dev>
References: <230316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230316#issuecomment-1537247039
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin At least we need to remove `\n` from X-Restart-Triggers. I'll edit the PR to preseve human-readability.
