From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo metadata` complains about that `GLIBCXX_3.4.30` was not found
Date: Thu, 23 Feb 2023 18:15:58 +0000
Message-ID: <217880.c1442223682@nixpkgs.nixlore.dev>
In-Reply-To: <217880@nixpkgs.nixlore.dev>
References: <217880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217880#issuecomment-1442223682
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After trying to isolate the project folder I tried doing a couple of other things, in the end, it seems that deleting all non-source files resulted in it working again. I apologize if this might have been a trivial issue... As I mentioned I first encountered this issue in a rather roundabout way
