From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Fri, 31 Mar 2023 02:11:45 +0000
Message-ID: <223712.c1491189547@nixpkgs.nixlore.dev>
In-Reply-To: <223712@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#issuecomment-1491189547
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me.
I had been wanting to do this, but was waiting for #215880 to get merged.

I'd also gone and packaged dynaconf in #214863, but since then @kannibalox removed the dependency on dynaconf.

You'll need to add yourself as a maintainer, it's why ofborg is failing.
That should be a separate commit. You can see the feedback I got on this in https://github.com/NixOS/nixpkgs/pull/214856
