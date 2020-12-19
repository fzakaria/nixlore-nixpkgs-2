From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Sat, 19 Dec 2020 02:47:34 +0000
Message-ID: <106759.c748408238@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-748408238
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also worth noting, although it doesn't prevent cross-compilation: https://github.com/NixOS/nixpkgs/commit/b3640e024f01453b3c4f720135dc6cff529da8ab results in a separate libbfd, and therefore llvm, being built when target = aarch32, despite both of those tools being target-agnostic.
