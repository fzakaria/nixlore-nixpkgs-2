From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Safe and readable ExecStart for systemd proposal
Date: Sun, 09 Jan 2022 10:47:46 +0000
Message-ID: <154123.c1008273471@nixpkgs.nixlore.dev>
In-Reply-To: <154123@nixpkgs.nixlore.dev>
References: <154123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154123#issuecomment-1008273471
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be a good idea. What I would like to avoid is a UI where we have `serviceConfig.ExecStart` and `execStarts` where both accept a different format. To stay true to our currently principles the `serviceConfig` arguments aren't really converting their values (other than changing booleans and allowing lists).

Perhaps we should call ist startScripts and support defining a script (as text) and the prefix for that only. What is the gain of the args/argv separation other than it being a syscall thing that nobody should have to care about.
