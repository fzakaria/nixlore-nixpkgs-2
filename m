From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Faulty hashes in openjdk8 prevent build of bazel
Date: Wed, 09 Dec 2020 10:31:35 +0000
Message-ID: <106381.c741682854@nixpkgs.nixlore.dev>
In-Reply-To: <106381@nixpkgs.nixlore.dev>
References: <106381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106381#issuecomment-741682854
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we usw something else than the file hash? It seems that the hash from tagged revision changes from time to time since it seems the archive is generated on the fly.

On 9 December 2020 11:11:27 CET, Philipp Hausmann <notifications@github.com> wrote:
>This looks related:
>https://github.com/NixOS/nixpkgs/pull/103171
>https://discourse.nixos.org/t/hash-mismatch-building-jre-on-release-20-09/9898/5
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/106381#issuecomment-741672013

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
