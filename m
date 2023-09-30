From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Sat, 30 Sep 2023 11:32:00 +0000
Message-ID: <179136.c1741745702@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-1741745702
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made #258184, which fixes the problems you encountered with `fetch-deps` - you should be able to run `fetch-deps` when `nugetDeps` is set to `null`. I've also updated docs to hopefully make it more clear on how to generate the `deps.nix` file.

@YoshiRulz - good suggestion on the optimizations, they are unfortunately impossible now with changes to how the sdk-specific dependencies are structured.
