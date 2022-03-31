From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.getLib for OpenSSL libraries
Date: Thu, 31 Mar 2022 08:45:42 +0000
Message-ID: <166430.c1084277952@nixpkgs.nixlore.dev>
In-Reply-To: <166430@nixpkgs.nixlore.dev>
References: <166430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166430#issuecomment-1084277952
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this does not change OpenSSL itself, right? Does `getLib` return a different path than `out` alrerady? (trying to understand the rebuild set)
