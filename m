From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: fix enableMySQL (use libmysqlclient.dev)
Date: Wed, 12 May 2021 15:39:58 +0000
Message-ID: <122693.c839875221@nixpkgs.nixlore.dev>
In-Reply-To: <122693@nixpkgs.nixlore.dev>
References: <122693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122693#issuecomment-839875221
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I probably forgot to unset my `NIX_PATH`, when I tested the backport.

Nobody seems to have complained on 20.09 so far, but I'd still say this is worth backporting.
