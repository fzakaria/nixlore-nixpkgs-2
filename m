From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Thu, 06 Jan 2022 21:57:25 +0000
Message-ID: <120479.c1006963748@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1006963748
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to init at <= 0.10.0 first (as soon as the PR builds) and then upgrade to 0.13.1 in a separate PR, to be honest. The reason is that 0.11.0 depends on `skia-pathops` (https://github.com/ManimCommunity/manim/commit/af462e83cc3cf8830e8560891a484043ef34ed9b), which is likely to be much harder to package.
