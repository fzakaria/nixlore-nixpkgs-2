From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.virtualenv fails to build because of dependency on freezegun-1.2.2 not supported for python 2.7
Date: Wed, 19 Oct 2022 17:58:20 +0000
Message-ID: <196784.c1284380208@nixpkgs.nixlore.dev>
In-Reply-To: <196784@nixpkgs.nixlore.dev>
References: <196784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196784#issuecomment-1284380208
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`freezegun` dropped support for Python 2 a little over 2 years ago with [1.0.0](https://github.com/spulec/freezegun/blob/1.0.0/CHANGELOG). And I guess that `freezegun` would only be the start of module which dropped support for Python 3.
