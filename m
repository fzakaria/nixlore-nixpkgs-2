From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 23:34:57 +0000
Message-ID: <176557.c1198725281@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1198725281
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fantastic addition. Albeit the PR is so large that I cannot imagine anyone seriously reviewing it in full. I only worked through the documentation part and only skimmed the code.

My only major request (next to dropping the cultural reference in the module documentation) is to have a guide how to roughly perform evaluation in your head, because all of the examples read like magic. Right now I would have to dive through code to understand what they actually do and what they evaluate to. I would not be confident at all to start writing my own tests. Maybe a brief documentation of the test framework architecture would be in order, as an introductory subsection.

Ideally you would sit down with someone and watch them using the documentation to write a test on their own, it will reveal the most pressing problems with the explanations.
