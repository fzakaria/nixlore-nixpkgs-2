From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.iproute 1.7.12 fails to pass the tests
Date: Fri, 26 May 2023 12:31:52 +0000
Message-ID: <231216.c1564321762@nixpkgs.nixlore.dev>
In-Reply-To: <231216@nixpkgs.nixlore.dev>
References: <231216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231216#issuecomment-1564321762
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't do much here, since the failure is caused by the kernel you are using which nixpkgs doesn't (directly) control. Which kernel versions are not affected is discussed in the thread @dguibert has linked.

Hopefully nixpkgs will soon also ship a kernel by default that is not affected, so if you're using nixpkgs upgrading will be enough.
