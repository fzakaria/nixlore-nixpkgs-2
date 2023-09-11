From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Mon, 11 Sep 2023 15:57:20 +0000
Message-ID: <254561.c1714168195@nixpkgs.nixlore.dev>
In-Reply-To: <254561@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#issuecomment-1714168195
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @ajs124 . We really should try to build from source. If there are issues with that in the new version let's look into them in detail. There are usually workarounds for builds trying to download dependencies at build time.

I'd also recommend upgrading the package as much as possible until the current build no longer works (as a separate PR perhaps)
For example, if the current version on nixpkgs is 2.6.4 maybe upgrading the git ref to some 2.7.x version still works without changing anything else. Such an upgrade still provides some value.
