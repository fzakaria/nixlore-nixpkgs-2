From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM native images unnecessarily reference the GraalVM store path
Date: Tue, 05 Oct 2021 09:02:08 +0000
Message-ID: <140544.c934211482@nixpkgs.nixlore.dev>
In-Reply-To: <140544@nixpkgs.nixlore.dev>
References: <140544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-934211482
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's a similar approach I had in mind! Tested this a week ago or so and just now remembered to open an issue about this.

One thing that's suboptimal is that it needs manual intervention for downstream users to benefit from this. Can't we inject the library path option in a wrapper for `native-image` or something?
