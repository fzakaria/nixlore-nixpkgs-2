From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Sat, 05 Feb 2022 14:11:28 +0000
Message-ID: <158157.c1030632003@nixpkgs.nixlore.dev>
In-Reply-To: <158157@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#issuecomment-1030632003
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to also mark `apache-beam` broken for Python 3.10 as it cannot be imported due to the removal of the top-level types in the `collections` module in Python 3.10.

The latest version supported by upstream is 3.8 (see https://github.com/apache/beam/blob/master/sdks/python/setup.py#L256), it just happens to also work on 3.9 but yeah, I'm not too surprised it breaks afterwards. I think it's reasonable indeed to constrain it to <= 3.9 for now.
