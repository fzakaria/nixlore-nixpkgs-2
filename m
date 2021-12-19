From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: run fsck on battery too
Date: Sun, 19 Dec 2021 13:34:51 +0000
Message-ID: <151156.c997393515@nixpkgs.nixlore.dev>
In-Reply-To: <151156@nixpkgs.nixlore.dev>
References: <151156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151156#issuecomment-997393515
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In an ideal world, we'd probably instead look for a "good enough" charge level and ask with a timeout if the user wants to continue with fsck anyway. Let's say under 30% of power.
> 
> But I don't want to move the goalposts on that. Don't take this as a rejection, but a way forward if other maintainers don't like the idea of removing this.

I think one of the referenced issues just said that if you are not at home (so on battery) you don't want to wait for the fsck if you e.g. want to show somebody something so I think charge level wasn't even an argument
