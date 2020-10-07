From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: 0.31.0 -> 0.32.0
Date: Wed, 07 Oct 2020 06:50:38 +0000
Message-ID: <98622.c704733676@nixpkgs.nixlore.dev>
In-Reply-To: <98622@nixpkgs.nixlore.dev>
References: <98622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98622#issuecomment-704733676
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose we mark it as `broken = stdenv.isDarwin`

Done.

I also removed the conditional vendor sha256 computation again and force pushed to the branch, original branch still available [here](https://github.com/avdv/nixpkgs/tree/auto-update/wtf_v1).
