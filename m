From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Thu, 19 Aug 2021 04:20:01 +0000
Message-ID: <134758.c901597493@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-901597493
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream claims support M1 in v4.1 https://github.com/bazelbuild/bazel/issues/13099#issuecomment-823333720
Looks like an incompatible argument is supplied to ar
