From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prodict: init at 0.8.6
Date: Fri, 18 Nov 2022 03:51:07 +0000
Message-ID: <189748.c1319507995@nixpkgs.nixlore.dev>
In-Reply-To: <189748@nixpkgs.nixlore.dev>
References: <189748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189748#issuecomment-1319507995
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin build fails because macos filesystem is case insensitive
> 
> Do `mv ... ... || true` to ignore the error

@Artturin Good catch, thanks.  I've used `if` instead of `|| true` for readability and to error when the issue is fixed upstream.
