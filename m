From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx: use github source & enable many more tests
Date: Sun, 12 Feb 2023 20:48:23 +0000
Message-ID: <214990.c1427129051@nixpkgs.nixlore.dev>
In-Reply-To: <214990@nixpkgs.nixlore.dev>
References: <214990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214990#issuecomment-1427129051
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. What happens if you just do `genericBuild` instead of `patchPhase; configurePhase; setuptoolsBuildPhase`? It's closer to what the build process does.
