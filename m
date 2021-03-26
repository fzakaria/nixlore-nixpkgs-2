From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Fri, 26 Mar 2021 17:57:25 +0000
Message-ID: <117614.c808412701@nixpkgs.nixlore.dev>
In-Reply-To: <117614@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#issuecomment-808412701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we just use `pytestCheckHook` but disable the specific test on Python 3.9?
