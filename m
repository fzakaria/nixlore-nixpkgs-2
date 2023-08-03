From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Thu, 03 Aug 2023 12:23:21 +0000
Message-ID: <245365.c1663887125@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1663887125
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chvp Thanks very much!  but I got following error:

```
Preparing the "docker" executor
ERROR: Failed to remove network for build
ERROR: Preparation failed: proxy: unknown scheme: http
Will be retried in 3s ...
ERROR: Failed to remove network for build
ERROR: Preparation failed: proxy: unknown scheme: http
Will be retried in 3s ...
ERROR: Failed to remove network for build
ERROR: Preparation failed: proxy: unknown scheme: http
Will be retried in 3s ...
ERROR: Job failed (system failure): proxy: unknown scheme: http
```

seems it's the proxy settings cause this issue.
