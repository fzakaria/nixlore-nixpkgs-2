From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix smartcards (yubikeys) on Darwin
Date: Tue, 15 Nov 2022 13:52:08 +0000
Message-ID: <201314.c1315339075@nixpkgs.nixlore.dev>
In-Reply-To: <201314@nixpkgs.nixlore.dev>
References: <201314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201314#issuecomment-1315339075
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `disable-ccid` from scdaemon.conf & compiled gnupg with said option, and can confirm this fixes the issue for me.
