From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 14:40:33 +0000
Message-ID: <89731.c695221368@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695221368
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead, I see that you're overriding the value of jdk at the callPackage call site in all-packages.nix. I'm not sure I have an opinion on which is right, but I'm curious what your reasoning is for doing it this way.

This is the standard way to override versions (there are already lots of `jdk = jdk11` etc.).
