From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Wed, 09 Dec 2020 04:50:42 +0000
Message-ID: <102151.c741525065@nixpkgs.nixlore.dev>
In-Reply-To: <102151@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#issuecomment-741525065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102151` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.numdifftools
- python38Packages.numdifftools

  3 packages built:

- python27Packages.algopy
- python37Packages.algopy
- python38Packages.algopy

numdifftools:
```
pytestCheckPhase
Executing pytestCheckPhase
/nix/store/dmk4k9srjj8ajmybrlic4cvagabsy848-python3.7-pep8-1.7.1/lib/python3.7/site-packages/pep8.py:110: FutureWarning: Possible nested set at position 1
  EXTRANEOUS_WHITESPACE_REGEX = re.compile(r'[[({] | []}),;:]')
  [0mm============================= test session starts ==============================
  platform linux -- Python 3.7.9, pytest-6.1.2, py-1.9.0, pluggy-0.13.1
  rootdir: /build/numdifftools-0.9.39, configfile: setup.cfg
  plugins: hypothesis-5.30.0, pep8-1.0.6
  collecting ... ^Mcollected 0 items / 1 error

  ==================================== ERRORS ====================================
  ________________________ ERROR collecting test session _________________________
  Direct construction of Pep8Item has been deprecated, please use Pep8Item.from_parent.
  See https://docs.pytest.org/en/stable/deprecations.html#node-construction-changed-to-node-from-parent for more details.
  !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
  [0mm=============================== 1 error in 0.17s ===============================
```
