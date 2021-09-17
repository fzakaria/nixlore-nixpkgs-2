From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Fri, 17 Sep 2021 11:15:26 +0000
Message-ID: <133807.c921714565@nixpkgs.nixlore.dev>
In-Reply-To: <133807@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#issuecomment-921714565
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse `toYAML` is part of `lib`, which is `system`-agnostic, so it can't depend on a package. This implementation does need a package, so they have to be different.
