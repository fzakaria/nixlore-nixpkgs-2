From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.preprocess-cancellation: Fetch from PyPi
Date: Mon, 02 May 2022 14:03:30 +0000
Message-ID: <171190.c1114919815@nixpkgs.nixlore.dev>
In-Reply-To: <171190@nixpkgs.nixlore.dev>
References: <171190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171190#issuecomment-1114919815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> let's just fetch the wheel from PyPi.

You are fetching the source tarball, not the wheel. Which is good because that is acceptable while fetching the wheel should be avoided at all time.
