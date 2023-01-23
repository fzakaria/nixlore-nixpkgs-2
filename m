From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-security-too: fix compatibility with sqlalchemy
Date: Mon, 23 Jan 2023 14:29:48 +0000
Message-ID: <211364.c1400441586@nixpkgs.nixlore.dev>
In-Reply-To: <211364@nixpkgs.nixlore.dev>
References: <211364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211364#issuecomment-1400441586
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211364` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python311Packages.flask-security-too

  1 package built:

- python310Packages.flask-security-too

---

Failing packages (Note it is Python 3.11):

* python3.11-pony-0.7.16
  - pony 0.7.16 requires Python of one of the following versions: 3.6-3.10. You have version 3.11.1
* python3.11-rednose-1.3.0
  - AssertionError: False is not true
