From: "yeongsheng-tan" <yeongsheng-tan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 8.0 build fails on macOS with "Could not run sw_vers" message
Date: Tue, 10 Aug 2021 07:24:11 +0000
Message-ID: <132288.c895794630@nixpkgs.nixlore.dev>
In-Reply-To: <132288@nixpkgs.nixlore.dev>
References: <132288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132288#issuecomment-895794630
X-GitHub-Login: yeongsheng-tan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any help to get `mysql-8.0.26` to build in nix-shell when running in macOS Big Sur? Adding `libtirpc` package as suggested being requirement for `mysql-8.0.26` from Oracle/MySQL website for building with source does not help since it seems `libtirpc` is not supported in macOS Big Sur.
