From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: fix paradox launchers, and electron apps
Date: Wed, 09 Dec 2020 17:06:52 +0000
Message-ID: <106409.c741910763@nixpkgs.nixlore.dev>
In-Reply-To: <106409@nixpkgs.nixlore.dev>
References: <106409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106409#issuecomment-741910763
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> I do. Something broke quite awfully after steam got automagically updated and I haven't been able to play most of my games since yesterday but I'm not sure if this is related. Every game throws a different set of errors such as ` Failed to create SDL window: Couldn't find matching GLX visual`


I am also had this SDL error on Sunday with Left 4 Dead 2. At least CSGO still works.

As for Proton >= 5.13, from what I understand, it is an internal change on how sandboxing is done, which does not play well with nixpkgs' version of steam runtime, see https://github.com/NixOS/nixpkgs/issues/100655

I will try steam from master later and report.
