From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-nuget-deps: support netrc and private repositories
Date: Thu, 15 Jun 2023 15:20:44 +0000
Message-ID: <237926.c1593276599@nixpkgs.nixlore.dev>
In-Reply-To: <237926@nixpkgs.nixlore.dev>
References: <237926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237926#issuecomment-1593276599
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using [fetchurlBoot](https://nixos.wiki/wiki/Enterprise) instead of builtins.fetchurl at least keeps the download in the build stage (where it can be parallelized/distributed) instead of the eval stage. And I agree that it shouldn't be used by default.
