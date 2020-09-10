From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrony: Run as unprivileged user.
Date: Thu, 10 Sep 2020 22:58:38 +0000
Message-ID: <97718.c690774952@nixpkgs.nixlore.dev>
In-Reply-To: <97718@nixpkgs.nixlore.dev>
References: <97718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97718#issuecomment-690774952
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to a discussion on the mailing list this mostly works, however it can cause issues for some functions: https://www.mail-archive.com/chrony-users@chrony.tuxfamily.org/msg01751.html

However maybe it would make sense to downgrade the current assertion to a warning.
