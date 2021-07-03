From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops-1.7: no longer builds on master and 21.05
Date: Sat, 03 Jul 2021 13:52:05 +0000
Message-ID: <127423.c873410969@nixpkgs.nixlore.dev>
In-Reply-To: <127423@nixpkgs.nixlore.dev>
References: <127423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127423#issuecomment-873410969
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked for a revert on the Python 2 support drop on the "certifi" package. That package has almost no code and I speculate that Python 2 support was dropped to be a "good citizen". I argued that this sets up older code to have holes in their certificate checking. Not sure if I will get any traction with the maintainer though.

See https://github.com/certifi/python-certifi/commit/5efdd48f719d9c3c7c8f9a812da2256d088eab78
