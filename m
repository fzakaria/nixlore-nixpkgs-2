From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: 1.1.3 -> 1.1.4
Date: Thu, 21 Jul 2022 12:51:37 +0000
Message-ID: <182333.c1191446361@nixpkgs.nixlore.dev>
In-Reply-To: <182333@nixpkgs.nixlore.dev>
References: <182333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182333#issuecomment-1191446361
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fixed ARM build
> 
> So, you should add it to platforms.
> 
> Also, shouldn't you be using the platforms from nixpkgs instead of hardcoded strings?

you're right actually haha, I abided by your suggestions, but do keep in mind that not using strings means that I have to use interjectLists to make it work.
