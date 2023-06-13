From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Tue, 13 Jun 2023 10:06:43 +0000
Message-ID: <236890.c1588980572@nixpkgs.nixlore.dev>
In-Reply-To: <236890@nixpkgs.nixlore.dev>
References: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890#issuecomment-1588980572
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (I was seeing the same error with 0.17.2 as well until I gave the lemmy database user pg superuser)
> 
> How do I do this? I tried `sudo usermod -a -G sudo lemmy`, it didn't change anything.

that just adds lemmy to sudo group, it will not fix this issue, it just adds a potential vulnerability
