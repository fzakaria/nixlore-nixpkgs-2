From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Tue, 28 Sep 2021 12:40:20 +0000
Message-ID: <138274.c929171266@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-929171266
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something has been broken with the darwin build for a while, although previously in a different way.
> eg https://github.com/NixOS/nixpkgs/runs/1959980556 (coq_8_13: 8.13.0 → 8.13.1) has no log just "This check concluded as stale."

It seems that this happens because ofborg will sometimes never run these Darwin tests. And this seems to be happening again now.
