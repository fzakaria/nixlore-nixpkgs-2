From: "kamronm" <kamronm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hare programming language: init
Date: Sat, 30 Apr 2022 03:27:45 +0000
Message-ID: <170359.r958421379@nixpkgs.nixlore.dev>
In-Reply-To: <170359@nixpkgs.nixlore.dev>
References: <170359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170359#pullrequestreview-958421379
X-GitHub-Login: kamronm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested a few examples from the hare tutorial on both x86 and aarch64 NixOS and it worked well.

Everything looks good to me, but it would be nice for people with more experience to take a look given the two pull requests for hare (e.g. do dependencies need to be specified in both buildInputs and nativeBuildInputs? is this what depsBuildTarget is for? is it even necessary given the other PR uses only one or the other?)
