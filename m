From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.keras: 2.4.3 -> 2.7.0
Date: Fri, 10 Dec 2021 15:27:27 +0000
Message-ID: <147418.c991064978@nixpkgs.nixlore.dev>
In-Reply-To: <147418@nixpkgs.nixlore.dev>
References: <147418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147418#issuecomment-991064978
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `einops` is broken on Hydra. The `umap-learn` is probably broken by this PR, but it's also broken in the same way in the upstream CI build: https://dev.azure.com/lelandmcinnes/UMAP%20project%20builds/_build/results?buildId=507&view=logs&j=a7a13765-38c1-5bc9-e079-697f9322f239&t=bbe0dc9f-c6da-5876-be31-7c63bba3316e
