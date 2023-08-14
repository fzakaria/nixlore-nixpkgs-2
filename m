From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Django nonefield
Date: Mon, 14 Aug 2023 18:49:38 +0000
Message-ID: <210794.c1677888590@nixpkgs.nixlore.dev>
In-Reply-To: <210794@nixpkgs.nixlore.dev>
References: <210794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210794#issuecomment-1677888590
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for that failure is because you need to add the python package called `packaging` to the dependencies of `django-nine`. I have got a working version here https://github.com/NixOS/nixpkgs/commit/e515223a1bab66fe7ab3aa5a962fb54d2c16a4e7 which you can use as inspiration. That commit would need to be split into three , one for the addition of you onto the maintainer list, one for `django-nine` and one for `django-nonefield` . Then we can merge it.
