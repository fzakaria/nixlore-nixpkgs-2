From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: disable failing test `test.fileclone` on aarch64-darwin
Date: Sun, 11 Jun 2023 06:09:06 +0000
Message-ID: <237145.c1586032942@nixpkgs.nixlore.dev>
In-Reply-To: <237145@nixpkgs.nixlore.dev>
References: <237145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237145#issuecomment-1586032942
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns I wasn't able to pull `ccache` from cache so maybe it failed in hydra at some point? The test also seems to only fail on aarch64-darwin and is skipped on ofborg and x86_64-darwin. It might be filesystem dependent? https://github.com/ccache/ccache/blob/46a00eaef1861184f52b63835a167d9768c43873/test/suites/fileclone.bash#L4
