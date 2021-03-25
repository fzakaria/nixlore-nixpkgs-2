From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Thu, 25 Mar 2021 21:13:09 +0000
Message-ID: <117614.c807498155@nixpkgs.nixlore.dev>
In-Reply-To: <117614@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#issuecomment-807498155
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked at the way that upstream runs their tests, and they do not use pytest. They use this line: https://github.com/python-ldap/python-ldap/blob/master/tox.ini#L16-L17.

but they do have this as well: <https://github.com/python-ldap/python-ldap/blob/2fb97af1e025a95d1ea86b9aeac6235358e52278/tox.ini#L66-L69>
