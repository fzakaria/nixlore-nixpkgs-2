From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to 22.11 (nix flakes), nvidia in sync mode leads to notebook screen turned off
Date: Tue, 13 Dec 2022 15:35:09 +0000
Message-ID: <204969.c1348821324@nixpkgs.nixlore.dev>
In-Reply-To: <204969@nixpkgs.nixlore.dev>
References: <204969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204969#issuecomment-1348821324
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're not using reverse prime sync, afaik having a muxless GPU doesn't make a difference. You also might want to tag other people for visibility.

I am curious why you're using `lib.mkForce true`.  Is something else setting it to false? It makes me wonder if maybe something isn't right with your configuration. What is your Xorg/NVIDIA related configuration?

Also Xorg logs would probably be helpful.
