From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Sat, 21 Nov 2020 19:57:46 +0000
Message-ID: <102398.c731628880@nixpkgs.nixlore.dev>
In-Reply-To: <102398@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#issuecomment-731628880
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I can do the stuff with the patch.

About your question with the catalog and stuff: I don't know.
When building with `enableStandardFeatures`, these patches are applied as well and they also seem to be required when building without standard features now.
Later `a2x` executions (by downstream builds) failed, so inserted the paths.
