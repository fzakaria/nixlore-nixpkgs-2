From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-timeout: update patch URL
Date: Sat, 30 Jan 2021 06:33:47 +0000
Message-ID: <111268.c770167020@nixpkgs.nixlore.dev>
In-Reply-To: <111268@nixpkgs.nixlore.dev>
References: <111268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111268#issuecomment-770167020
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to have been merged in newer versions of pytest-timeout, [for example](https://github.com/pytest-dev/pytest-timeout/blob/master/test_pytest_timeout.py#L135) and the patch is no longer specified in nixpkgs master which uses the newer version. I figured adding the patch directly was less intrusive to 20.09 then bumping the version to follow master though.
