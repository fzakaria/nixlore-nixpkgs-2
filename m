From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Mon, 16 Oct 2023 12:44:18 +0000
Message-ID: <260915.c1764404435@nixpkgs.nixlore.dev>
In-Reply-To: <260915@nixpkgs.nixlore.dev>
References: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915#issuecomment-1764404435
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well thankfully there will only be one STS active at any point, so I think adding -sts is fine. LTS might be confusing, but -lts to point to the most-recent LTS, I would be ok with.
And I suggest we not add -preview as that only applies to a short time frame prior to the release.

TLDR I'm ok with `-sts` and `-lts`, but I wouldn't add `-preview`
