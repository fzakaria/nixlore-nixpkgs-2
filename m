From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nixos-rebuild switch --upgrade: trollius-2.2.post1 not supported for interpreter python3.8
Date: Sat, 20 Mar 2021 15:30:15 +0000
Message-ID: <116950.c803380166@nixpkgs.nixlore.dev>
In-Reply-To: <116950@nixpkgs.nixlore.dev>
References: <116950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116950#issuecomment-803380166
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-unstable in the issue is using 29b0d4d0b60, the fix has landed after that in c75c92f536ed32a83081a4725fd77b3162a07c9f. The 20.09 is not affected because, there, the APScheduler has `doCheck = false`.
