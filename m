From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fresh install - Error: Command "upgrade" is not defined.
Date: Fri, 05 Feb 2021 23:20:03 +0000
Message-ID: <111175.c774340234@nixpkgs.nixlore.dev>
In-Reply-To: <111175@nixpkgs.nixlore.dev>
References: <111175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111175#issuecomment-774340234
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasp have you checked whether repeated `occ:install` calls are actually safe? Especially if you want to "work out" your options iteratively.

> I don't know I need to reproduce this on the machine in question. i can try

Yeah please do that. You can also answer my question "Was there any existing state in /var/lib/nextcloud during your install attempt?". This is IIRC the main cause for problems like this.
