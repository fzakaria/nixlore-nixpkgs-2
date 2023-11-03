From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Fri, 03 Nov 2023 13:33:02 +0000
Message-ID: <185234.c1792444498@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1792444498
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so here's my very simple proposal:

- A module is declared
- An option is declared (under `options`)
- An option is set (fka defined, under `config`)
- No mention of values

The error above would become "The option $x is used but not set".
