From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: fix unclean shutdown due to sqlite error
Date: Fri, 17 Dec 2021 16:05:32 +0000
Message-ID: <150115.c996838321@nixpkgs.nixlore.dev>
In-Reply-To: <150115@nixpkgs.nixlore.dev>
References: <150115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150115#issuecomment-996838321
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating audacity to 3.1.2, but didn’t succeed because upstream no longer allows linking against ffmpeg. I don’t currently have the time to look into this more, but if anyone is interested to have a try at this, my (unfinished) approach can be found [here](https://github.com/sbruder/nixpkgs/tree/audacity-3.1.2).
