From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kde-frameworks: 5.99 -> 5.100
Date: Mon, 14 Nov 2022 23:22:50 +0000
Message-ID: <201206.c1314539089@nixpkgs.nixlore.dev>
In-Reply-To: <201206@nixpkgs.nixlore.dev>
References: <201206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201206#issuecomment-1314539089
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 4 regressions are:
- bcompare upstream source is gone
- kmplayer and krunner-pass are hitting a very weird cmake thing that I do not understand (see https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$OYTz8gVUe4fXyG-qiiy-N_Xqzsb4JUwwyydY25C0z4w?via=nixos.org&via=matrix.org&via=nixos.dev)
- ksmoothdock is having -Werror issues with deprecated APIs and upstream seems unmaintained, should be a trivial fix tbh
