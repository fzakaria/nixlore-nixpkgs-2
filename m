From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Thu, 05 Jan 2023 21:57:51 +0000
Message-ID: <204031.c1372830606@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1372830606
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I vote wait for it to be needed (once more derivations must be added to "binPath"). 

Seems like bikeshedding here. My argument would be: have the variable there so that new contributors don't just add dependencies to the shell code directly. If it were my code I would agree, an extra variable with a single element array is frivolous, but for the sake of providing training wheels I think it should be included.
