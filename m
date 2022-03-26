From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hacking: disable only failing tests
Date: Sat, 26 Mar 2022 13:34:44 +0000
Message-ID: <165437.c1079695827@nixpkgs.nixlore.dev>
In-Reply-To: <165437@nixpkgs.nixlore.dev>
References: <165437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165437#issuecomment-1079695827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Failure of these tests is probably due to a newer flake8 version in nixpkgs.)

I am not at all interested in running flake8 because enforcing styles is good in the upstream repository but in the downstream distro we don't care about such failures.

Since there is nothing else in this PR which gets fixed or improved I am going to close it.
