From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python applications propagate python and messes up PATH
Date: Fri, 29 Apr 2022 11:49:43 +0000
Message-ID: <170887.c1113210908@nixpkgs.nixlore.dev>
In-Reply-To: <170887@nixpkgs.nixlore.dev>
References: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887#issuecomment-1113210908
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this was closed prematurely. If `yq` is primarily a Python application, I believe it should not live in `python-modules` and should also use `buildPythonApplication` instead of `buildPythonPackage` which would prevent this issue I believe.
