From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Wed, 27 Apr 2022 20:01:38 +0000
Message-ID: <164879.c1111426579@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1111426579
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A number of various GIS packages depending on proj broke over the course of the last month, and have been broken since before this PR, per hydra -- it seems very likely due to gcc 10->11 given the timing. I've gone ahead and marked all of the ones that fail on Linux as broken.
