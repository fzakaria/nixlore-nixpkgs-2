From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.63.0 -> 1.63.1
Date: Tue, 18 Jul 2023 01:51:55 +0000
Message-ID: <244073.r1533971357@nixpkgs.nixlore.dev>
In-Reply-To: <244073@nixpkgs.nixlore.dev>
References: <244073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244073#pullrequestreview-1533971357
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should do
```
patches = rclone.patches or [ ];
```
