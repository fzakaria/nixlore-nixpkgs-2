From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwid: disable tests for pythons < 3
Date: Thu, 13 Aug 2020 14:34:12 +0000
Message-ID: <95339.c673515279@nixpkgs.nixlore.dev>
In-Reply-To: <95339@nixpkgs.nixlore.dev>
References: <95339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95339#issuecomment-673515279
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

salut_a_toi seemed to be broken before because of this, but now still fails because of python2.7-wokkel-0.7.0
`ImportError: No module named zope.interface.verify`
