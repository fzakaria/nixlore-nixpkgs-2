From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: pipe ninja output through cat in hooks
Date: Sat, 05 Feb 2022 10:50:44 +0000
Message-ID: <149810.c1030599299@nixpkgs.nixlore.dev>
In-Reply-To: <149810@nixpkgs.nixlore.dev>
References: <149810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149810#issuecomment-1030599299
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alternative solution:

```sh
export TERM=dumb
ninja
```
