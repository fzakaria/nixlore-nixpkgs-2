From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.accelerate: init at 0.16.0
Date: Sun, 05 Feb 2023 18:15:03 +0000
Message-ID: <214694.r1284324217@nixpkgs.nixlore.dev>
In-Reply-To: <214694@nixpkgs.nixlore.dev>
References: <214694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214694#pullrequestreview-1284324217
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests fail with
```
ModuleNotFoundError: No module named 'evaluate'`
```
and
```
ModuleNotFoundError: No module named 'datasets'
```
See also https://github.com/huggingface/accelerate/blob/main/setup.py#L22
