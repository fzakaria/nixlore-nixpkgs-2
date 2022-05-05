From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mitmproxy: checks fail while building
Date: Thu, 05 May 2022 12:42:44 +0000
Message-ID: <170902.c1118501033@nixpkgs.nixlore.dev>
In-Reply-To: <170902@nixpkgs.nixlore.dev>
References: <170902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170902#issuecomment-1118501033
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a `pyOpenSSL` issue: https://github.com/pyca/pyopenssl/issues/873

Interestingly, installing the Homebrew version does work. From the issue linked, it seems that upgrading Python to 3.10 might work.
