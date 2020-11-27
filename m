From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [coursier] Provided Java environment is not being picked up
Date: Fri, 27 Nov 2020 15:15:00 +0000
Message-ID: <105126.c734880650@nixpkgs.nixlore.dev>
In-Reply-To: <105126@nixpkgs.nixlore.dev>
References: <105126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105126#issuecomment-734880650
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JesusMtnez Note that coursier picks up `$JAVA_HOME`, which you can use to override which Java is being used.
Which actually means that our derivation needs some sort of `unset JAVA_HOME` to be properly clean.
I am in the process of adding tests to a bunch of packages I personally use, so I'll put a note into my TODO list :)
