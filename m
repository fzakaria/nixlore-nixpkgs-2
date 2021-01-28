From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.regenmaschine: init at 3.1.1
Date: Thu, 28 Jan 2021 03:33:34 +0000
Message-ID: <109629.c768775218@nixpkgs.nixlore.dev>
In-Reply-To: <109629@nixpkgs.nixlore.dev>
References: <109629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109629#issuecomment-768775218
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe allowing local networking will appease the darwin sandbox.

```
  __darwinAllowLocalNetworking = true;
```
