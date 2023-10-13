From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.{jaxtyping,equinox}: update
Date: Fri, 13 Oct 2023 06:35:53 +0000
Message-ID: <260532.c1760980750@nixpkgs.nixlore.dev>
In-Reply-To: <260532@nixpkgs.nixlore.dev>
References: <260532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260532#issuecomment-1760980750
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm quick thoughts:
* Has anyone else packaged their own jaxtyping as a vendored part of a larger package?
* Are there multiple instantiations of jaxtyping in the transitive closure of the test dependencies? This could happen by eg one depending on jaxlib with `cudaSupport = true` and another with `cudaSupport = false`.
