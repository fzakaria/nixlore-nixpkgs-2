From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pydy: fix build
Date: Sat, 14 May 2022 19:05:33 +0000
Message-ID: <172948.c1126795966@nixpkgs.nixlore.dev>
In-Reply-To: <172948@nixpkgs.nixlore.dev>
References: <172948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172948#issuecomment-1126795966
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, it looks like these are failures due to the tests being overly reliant on the specific output of a specific sympy version. I confirmed this by temporarily reverting d6efbcc8694e964f64616b34b0651c9819169fdc and sure enough the tests pass. I think the best course of action is if I raise an issue upstream alerting them that their tests appear to fail against sympy 1.10. depending on their answer, we should probably just note this as the comment, possibly linking to the upstream issue.
