From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3 -m venv` creates virtualenv with read-only files that cannot be replaced
Date: Fri, 02 Oct 2020 18:26:26 +0000
Message-ID: <99156.c702889588@nixpkgs.nixlore.dev>
In-Reply-To: <99156@nixpkgs.nixlore.dev>
References: <99156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99156#issuecomment-702889588
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not denying this is an issue, but if you want to use venv with nix, you should look at <https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-consume-python-modules-using-pip-in-a-virtual-environment-like-i-am-used-to-on-other-operating-systems>

What's the purpose of re-initializing a venv after it's been created?
