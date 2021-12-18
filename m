From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: run fsck on battery too
Date: Sat, 18 Dec 2021 19:59:13 +0000
Message-ID: <151156.c997277330@nixpkgs.nixlore.dev>
In-Reply-To: <151156@nixpkgs.nixlore.dev>
References: <151156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151156#issuecomment-997277330
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an ideal world, we'd probably instead look for a "good enough" charge level and ask with a timeout if the user wants to continue with fsck anyway. Let's say under 30% of power.

But I don't want to move the goalposts on that. Don't take this as a rejection, but a way forward if other maintainers don't like the idea of removing this.
