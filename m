From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidsoap: use youtube-dl from PATH
Date: Mon, 12 Dec 2022 10:46:11 +0000
Message-ID: <205655.c1346258371@nixpkgs.nixlore.dev>
In-Reply-To: <205655@nixpkgs.nixlore.dev>
References: <205655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205655#issuecomment-1346258371
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I generally much prefer to have runtime dependencies in wrappers. I'm however okay with changing runtimePackages to be empty by default and maybe splitting the wrapping into a different derivation. Then people can do whatever they want.

There's a lot of "bloat" in the liquidsoap we're shipping already - just from the libraries and functionality we're compiling in, which is why I personally think it'd make sense to also ship all required runtime dependencies, so that it's as a complete package as it can be.
