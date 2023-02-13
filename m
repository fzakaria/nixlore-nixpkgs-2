From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.awswrangler: init at 2.19.0
Date: Mon, 13 Feb 2023 04:07:37 +0000
Message-ID: <213055.c1427309504@nixpkgs.nixlore.dev>
In-Reply-To: <213055@nixpkgs.nixlore.dev>
References: <213055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213055#issuecomment-1427309504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fails to build since https://github.com/NixOS/nixpkgs/pull/213324 was merged:
```
ERROR: No matching distribution found for pyarrow<10.1.0,>=2.0.0
```
