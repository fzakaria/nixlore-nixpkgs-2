From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: fix tests
Date: Sat, 21 Jan 2023 17:24:38 +0000
Message-ID: <211854.c1399293377@nixpkgs.nixlore.dev>
In-Reply-To: <211854@nixpkgs.nixlore.dev>
References: <211854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211854#issuecomment-1399293377
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oppened an issue upstream for the ``test_userpass_wait``and ``tess_userpass_wait_bytes`` tests [here](https://github.com/buildbot/buildbot/issues/6776). Fwiw, I have exactly the same failures as [here](https://hydra.nixos.org/build/204211282/), and it is not deterministic. The way I see it, we could disable these tests and merge this PR, and see if the tests get fixed upstream.
