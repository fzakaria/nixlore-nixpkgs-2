From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: init at unstable-2023-04-06
Date: Wed, 19 Apr 2023 17:26:45 +0000
Message-ID: <225058.c1515105427@nixpkgs.nixlore.dev>
In-Reply-To: <225058@nixpkgs.nixlore.dev>
References: <225058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225058#issuecomment-1515105427
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak I have integrated the upstream flake into my project. I have already found a hitch: I need `libllama.so`, which isn't built by that flake. I'm going to submit a fix upstream, but I have no way to test whether Darwin support, particularly `aarch64-darwin` support, will be affected. I mention all of this to highlight how the nixpkgs process compares to flakes.
