From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cppcheck-htmlreport doesn't work
Date: Mon, 01 Feb 2021 12:21:39 +0000
Message-ID: <111303.c770816987@nixpkgs.nixlore.dev>
In-Reply-To: <111303@nixpkgs.nixlore.dev>
References: <111303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111303#issuecomment-770816987
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ready to write a pull request yet, but documenting for when I have time to circle back and fix it that I was able to get this working with an override that sets ```depsHostHost = [pkgs.python.withPackages(ps: [ps.pygments]) ```
