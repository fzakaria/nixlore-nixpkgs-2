From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subversion: 1.12.2 -> 1.14.1
Date: Thu, 29 Apr 2021 16:01:56 +0000
Message-ID: <120731.c829364543@nixpkgs.nixlore.dev>
In-Reply-To: <120731@nixpkgs.nixlore.dev>
References: <120731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120731#issuecomment-829364543
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pythonpackages set propably

I added it as a regular package instead, because it's just a bunch of C headers, but if you install it with buildPythonPackage/setup.py, it's installed as a python library and missing the pkg-config file.
