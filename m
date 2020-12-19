From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generating multiple configurations and boot entries with a single rebuild
Date: Sat, 19 Dec 2020 13:12:40 +0000
Message-ID: <107198.c748473258@nixpkgs.nixlore.dev>
In-Reply-To: <107198@nixpkgs.nixlore.dev>
References: <107198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107198#issuecomment-748473258
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should be able to leverage the `specialisation` option. And if you use GRUB you'll get the multiple boot entries.
