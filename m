From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Improve musl support
Date: Sun, 29 Nov 2020 20:26:41 +0000
Message-ID: <105383.c735448931@nixpkgs.nixlore.dev>
In-Reply-To: <105383@nixpkgs.nixlore.dev>
References: <105383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105383#issuecomment-735448931
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to understand this better; could you explain what the relevant difference is here?
> 
> Also, you can remove the `targetPackages` argument I added.

When you compile stuff than any or all of the following platforms can be musl: build (the platform the build is running on), host (the platform the binary is built for) or target (the platform the compiler can compile code for). This is now correctly set by the expression.
