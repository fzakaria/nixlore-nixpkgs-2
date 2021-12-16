From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable from NixOS 21.05 crashes on attach file etc
Date: Thu, 16 Dec 2021 23:13:11 +0000
Message-ID: <136538.c996265520@nixpkgs.nixlore.dev>
In-Reply-To: <136538@nixpkgs.nixlore.dev>
References: <136538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136538#issuecomment-996265520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this problem by installing google-chrome in my base system NixOS config, rather than via the user's nix-env.  I am unsure why this makes a difference, but it does.
