From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django is causing diskcache to be disabled in Python
Date: Tue, 18 Aug 2020 02:48:02 +0000
Message-ID: <95725.c675217342@nixpkgs.nixlore.dev>
In-Reply-To: <95725@nixpkgs.nixlore.dev>
References: <95725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95725#issuecomment-675217342
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diskcache people have already changed their code to support django 2: https://github.com/grantjenks/python-diskcache/issues/136

So alternatively we can get the later diskcache version released and packaged up so it can start to be worked.

In the mean time, we can disable the tests with `doCheck = false;`.
