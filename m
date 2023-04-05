From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: 2.11.0 -> 2.11.1
Date: Wed, 05 Apr 2023 19:54:01 +0000
Message-ID: <224846.c1498036027@nixpkgs.nixlore.dev>
In-Reply-To: <224846@nixpkgs.nixlore.dev>
References: <224846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224846#issuecomment-1498036027
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seeking volunteer(s) to generate the deps hashes for aarch64-linux and aarch64-darwin

On that note, there were some experiments around forcing Bazel to fetch dependencies for all platforms at once in https://github.com/NixOS/nixpkgs/pull/219778/commits/aaf0d0a14fb9acfa5ed02b5dc7536551279646a9. This way there should be just one hash, which can be computed on any platform. I'm still unclear on whether that is actually already working, and I don't know if the same trick could be applied to tensorflow

(and my review will come in later, sorry 🙃 )
