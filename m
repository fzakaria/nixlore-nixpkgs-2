From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Tue, 02 Feb 2021 23:54:02 +0000
Message-ID: <107440.c772096732@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#issuecomment-772096732
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking the default behaviour of `buildMix` should probably remain the same for now, that is, it expects fetched deps passed as `beamDeps`. It might be nice in the interim, however, to add some way to tell `buildMix` to fetch your dependencies using `fetchMixDeps`, effectively automating the `fetchMixDeps` then pass as `beamDeps` to `buildMix` pattern. Is that any clearer?
