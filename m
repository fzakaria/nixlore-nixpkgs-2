From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: fix gcc-11 build by disabling a warning
Date: Fri, 17 Sep 2021 00:01:24 +0000
Message-ID: <138202.c921342619@nixpkgs.nixlore.dev>
In-Reply-To: <138202@nixpkgs.nixlore.dev>
References: <138202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138202#issuecomment-921342619
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be in favor of patching out -Werror. Breaking the build on what is essentially a linter error is a waste of time.
