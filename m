From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chronyd doesn't own state directory.
Date: Wed, 09 Sep 2020 19:53:32 +0000
Message-ID: <97546.c689784604@nixpkgs.nixlore.dev>
In-Reply-To: <97546@nixpkgs.nixlore.dev>
References: <97546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97546#issuecomment-689784604
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created https://github.com/NixOS/nixpkgs/pull/97592 with the simple solution of just not changing the owner to root.
