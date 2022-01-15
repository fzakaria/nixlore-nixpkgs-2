From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] meson: do not update ldconfig cache
Date: Sat, 15 Jan 2022 05:01:35 +0000
Message-ID: <155067.r853513330@nixpkgs.nixlore.dev>
In-Reply-To: <155067@nixpkgs.nixlore.dev>
References: <155067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155067#pullrequestreview-853513330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not suppose it is possible to detect when cross-compilation is occurring and apply the patch only then (to minimize rebuilds)?

If not, we might want to merge any other expensive PRs at the same time.

Otherwise LGTM.
