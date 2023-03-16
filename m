From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: baresip, migrate to cmake
Date: Thu, 16 Mar 2023 02:34:48 +0000
Message-ID: <220762.c1471192729@nixpkgs.nixlore.dev>
In-Reply-To: <220762@nixpkgs.nixlore.dev>
References: <220762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220762#issuecomment-1471192729
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry!

I think https://github.com/NixOS/nixpkgs/pull/218525 fixes this.  I developed and tested them together but wanted to take more time to be sure baresip was finding all of its dependencies.

I didn't realize that merging one without the other would break things.

We can either merge #218525 or else revert #218518 and 218520
