From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm{8,11}-ce: init at 20.2.0
Date: Sat, 31 Oct 2020 17:37:30 +0000
Message-ID: <99631.c719964573@nixpkgs.nixlore.dev>
In-Reply-To: <99631@nixpkgs.nixlore.dev>
References: <99631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99631#issuecomment-719964573
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@conferno 
> There is 20.2.1 already (#101438 )

So it *doesn't* look like there's a CE of 20.2.1 yet - given that, can we hold off on deduping this and graalvm-ce? I have a WIP of that up at https://github.com/glittershark/nixpkgs/commit/59d76a1b8ea1a6d6f0433275285118fbd34d6a46 if people wanna take a look, but until CE 20.2.1 is out I vote we just merge this and then do the deduping later.

cc @volth @hlolli
