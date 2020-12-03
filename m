From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add openjdk15
Date: Thu, 03 Dec 2020 01:56:57 +0000
Message-ID: <100403.c737609229@nixpkgs.nixlore.dev>
In-Reply-To: <100403@nixpkgs.nixlore.dev>
References: <100403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100403#issuecomment-737609229
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked this over somewhat, but haven't had time to try it locally.  Still trying to find that time.  :)

The only thing I noticed so far is: I don't think we ought to leave both jdk14 and jdk15 "exposed" in `all-packages.nix` -- jdk14 should be inlined as the bootstrap jdk for 15, nothing more.  This way we only have one non-LTS jdk for people to choose from.
