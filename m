From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dotnet-sdk_3: 3.1.19 -> 3.1.21 + dotnet-sdk_5: 5.0.10 -> 5.0.12
Date: Wed, 17 Nov 2021 21:12:29 +0000
Message-ID: <142468.c972035993@nixpkgs.nixlore.dev>
In-Reply-To: <142468@nixpkgs.nixlore.dev>
References: <142468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142468#issuecomment-972035993
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @prusnak ! 

@corngood I ran the `nix-shell -A msbuild --run createDeps` incorporating your changes into the current branch and the dependencies were again identical. The only thing I noticed is that sometimes the server returned an HTTP error code and the createDeps process stopped, and I had to re-try it a couple of times...
