From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.virtualenv fails to build because of dependency on freezegun-1.2.2 not supported for python 2.7
Date: Thu, 03 Nov 2022 11:53:23 +0000
Message-ID: <196784.c1301989266@nixpkgs.nixlore.dev>
In-Reply-To: <196784@nixpkgs.nixlore.dev>
References: <196784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196784#issuecomment-1301989266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add an older version of freezegun to the python2 overlay but python2 is EOL and more and more parts are being removed. Also this seems to be broken for a longer time. Closing
