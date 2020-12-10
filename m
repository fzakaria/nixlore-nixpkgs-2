From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 3.2.1 -> 3.3.1
Date: Thu, 10 Dec 2020 15:02:08 +0000
Message-ID: <106549.c742575471@nixpkgs.nixlore.dev>
In-Reply-To: <106549@nixpkgs.nixlore.dev>
References: <106549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106549#issuecomment-742575471
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Support for Python 3.5 has been removed due to low usage and maintenance burden.

Maybe add `disabled = pythonOlder "3.6";` in this case?
