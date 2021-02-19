From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xnu: update and restructure
Date: Fri, 19 Feb 2021 14:46:21 +0000
Message-ID: <110840.c782119795@nixpkgs.nixlore.dev>
In-Reply-To: <110840@nixpkgs.nixlore.dev>
References: <110840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110840#issuecomment-782119795
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing functions behind the FD_* macros will break any code that uses the select() system call.
