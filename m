From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-pluggy not buildable
Date: Fri, 26 Mar 2021 20:13:53 +0000
Message-ID: <117718.c808484055@nixpkgs.nixlore.dev>
In-Reply-To: <117718@nixpkgs.nixlore.dev>
References: <117718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117718#issuecomment-808484055
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because
  (a) python2 is EOL,
  (b) most upstream packages have already or are now dropping compatibility with python2, and
  (c) nixpkgs rarely keeps multiple versions of a single package in the package,

I think this is going to be an expected and increasingly common occurrence.

It's probably better to either pin your nixpkgs to an old revision or upgrade your stack to python3.
