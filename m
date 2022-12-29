From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-limiter: fix src non-reproducibility
Date: Thu, 29 Dec 2022 12:26:29 +0000
Message-ID: <194086.c1367285322@nixpkgs.nixlore.dev>
In-Reply-To: <194086@nixpkgs.nixlore.dev>
References: <194086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194086#issuecomment-1367285322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will return very weird information when `get_keywords()` is called. Maybe we should use `fetchPypi`?
