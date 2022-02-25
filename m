From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voms: init at 2021-05-04, xrootd: add voms support
Date: Fri, 25 Feb 2022 02:22:42 +0000
Message-ID: <161732.c1050453687@nixpkgs.nixlore.dev>
In-Reply-To: <161732@nixpkgs.nixlore.dev>
References: <161732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161732#issuecomment-1050453687
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to loosen the platform limit of `gsoap` and let it build on Mac, since MacPorts have it packed in their repo.

https://github.com/macports/macports-ports/blob/master/security/voms/Portfile
