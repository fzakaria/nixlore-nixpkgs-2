From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] papermc: added multiple versions
Date: Tue, 28 Dec 2021 02:27:11 +0000
Message-ID: <151474.c1001836127@nixpkgs.nixlore.dev>
In-Reply-To: <151474@nixpkgs.nixlore.dev>
References: <151474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151474#issuecomment-1001836127
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've actually gone ahead and implemented more packages in this in a (WIP) flake - https://github.com/jyooru/nix-minecraft-servers. The flake has packages for vanilla, paper, purpur and more.

For paper, I have a [script](https://github.com/jyooru/nix-minecraft-servers/blob/main/nix_minecraft_servers/paper.py) that generates some [json](https://github.com/jyooru/nix-minecraft-servers/blob/main/pkgs/paper.json), and then I parse that json in Nix and automatically create different packages for each version. This python -> json -> nix approach is also used in #150197.

I agree that this approach is cleaner than the manual approach taken in this PR.

Also, I'm happy to upstream any/all of the code in my flake into nixpkgs if that's wanted.
