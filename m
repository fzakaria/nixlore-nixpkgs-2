From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add patiencediff python library
Date: Mon, 07 Dec 2020 20:50:29 +0000
Message-ID: <106100.c740172472@nixpkgs.nixlore.dev>
In-Reply-To: <106100@nixpkgs.nixlore.dev>
References: <106100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106100#issuecomment-740172472
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I have made some changes to this PR:
- split into multiple commits; (The general rule is to have one commit per package or per a non-package directory.)
- named them according to the [CONTRIBUTING](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) guide;
- enabled patiencediff tests; (Did you copy `doCheck = false; # too complicated to setup` from another package?)
- changed its license from gpl2 to gpl2Plus. (Its source say "either version 2 of the License, or (at your option) any later version".)
