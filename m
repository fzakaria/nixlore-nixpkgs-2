From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook contains unused code intended for optimisation
Date: Thu, 03 Feb 2022 18:52:53 +0000
Message-ID: <148547.c1029298008@nixpkgs.nixlore.dev>
In-Reply-To: <148547@nixpkgs.nixlore.dev>
References: <148547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148547#issuecomment-1029298008
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, didn't see this so far. The patch back then definitely increased the performance for me noticeable and it definitely fixes a quadratic issue whenever something is added to the cache. But that doesn't mean that the code is free of quadratic runtime issues. My PR possibly fixed only one of several issues.
