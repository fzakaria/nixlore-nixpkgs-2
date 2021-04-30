From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix.gc.automatic`: default to true
Date: Fri, 30 Apr 2021 02:26:55 +0000
Message-ID: <120759.c829752667@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759#issuecomment-829752667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only run GC when the drive is out of space, if ever. I am sure most people do the same.

I have a nightly cron otherwise my disk would be full every day and thing stop working.
Also you do not want to sit looking at the command 20 minutes until it cleared the gigabytes out of the way.

But I am also a special power user.

> Also, some users mount /nix onto a larger and slower external drive.

This change is not targeted at them. We want to help people who run the a close to default installation.

> Constantly removing and re-downloading imperative tools is going to put more stress on your computer 

Building is far more stress.

> cache.nixos.org in the long run.

The bandwidth used is probably a bigger concern than if it stresses amazons servers.

----

The problem is that you don't easily know when gc is running and you might wonder why the system is slow.
