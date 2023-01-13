From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: default withLibBPF to false if isMips64
Date: Fri, 13 Jan 2023 10:53:41 +0000
Message-ID: <194149.c1381653912@nixpkgs.nixlore.dev>
In-Reply-To: <194149@nixpkgs.nixlore.dev>
References: <194149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194149#issuecomment-1381653912
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this and included everything I know about the situation in the commit message.  Realistically I am not likely to have time to fix this in the next few months.

I know that's not ideal, but in the meantime I think that disabling `systemd.LibBPF` on mips is less bad than having `systemd` simply be totally broken on mips.
