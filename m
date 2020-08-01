From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: fix several issues
Date: Sat, 01 Aug 2020 17:42:50 +0000
Message-ID: <94454.c667564709@nixpkgs.nixlore.dev>
In-Reply-To: <94454@nixpkgs.nixlore.dev>
References: <94454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94454#issuecomment-667564709
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot.
> 
> I wonder whether we should move `ExecStartPost` out of the main unit into a separate unit, though, since using `runuser` to switch to the superuser screams "uuuugly!" to me :-D

The scope of this PR is perfect in my opinion. I have 3 PRs to follow this one, 1 of which is doing exactly that :smile: 

@GrahamcOfBorg test postgresql postgresql-wal-receiver
