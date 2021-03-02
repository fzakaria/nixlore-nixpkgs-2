From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Local python packages not importable from nix-shell
Date: Tue, 02 Mar 2021 19:21:07 +0000
Message-ID: <106785.c789151664@nixpkgs.nixlore.dev>
In-Reply-To: <106785@nixpkgs.nixlore.dev>
References: <106785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106785#issuecomment-789151664
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue looks similar to #108525. The problem is related to the upgrade of setuptools to a newer version, in which site.py files are not included in the environment.
