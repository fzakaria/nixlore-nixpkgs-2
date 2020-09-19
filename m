From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 14:38:45 +0000
Message-ID: <89731.c695221180@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695221180
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I started looking at the commits here, I was expecting that the changes would be to replace references to `jdk` etc. with `jdk8` etc. in the individual nix expressions.  Not really sure why though.  :)  Instead, I see that you're overriding the value of `jdk` at the `callPackage` call site in `all-packages.nix`.  I'm not sure I have an opinion on which is right, but I'm curious what your reasoning is for doing it this way.
