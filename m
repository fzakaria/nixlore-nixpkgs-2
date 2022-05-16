From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 5 is EOL
Date: Mon, 16 May 2022 19:02:15 +0000
Message-ID: <173115.c1128028777@nixpkgs.nixlore.dev>
In-Reply-To: <173115@nixpkgs.nixlore.dev>
References: <173115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173115#issuecomment-1128028777
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `formula` package is also using .NET 5: https://github.com/NixOS/nixpkgs/blob/72cb3780a57881aa2fc5e2268380d85de7ea2b4c/pkgs/applications/science/logic/formula/default.nix . But this is because I made the PR upstream updating it from .NET 4 to 5. I suspect that the transition to 6 will be similarly easy.
