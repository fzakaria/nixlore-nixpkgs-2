From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 15:02:04 +0000
Message-ID: <89731.c695233821@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695233821
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a wider discussion which should be done outside of this PR.  As I've said, the `jdk = jdk11` pattern is already widespread (also for other packages).

I don't really have a strong opinion on this, except that it would be great to get rid of (the manually-written) `all-packages.nix` entirely.
