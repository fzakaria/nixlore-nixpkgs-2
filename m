From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.20.0 -> 0.21.0
Date: Wed, 05 Jul 2023 07:40:57 +0000
Message-ID: <241481.c1621209666@nixpkgs.nixlore.dev>
In-Reply-To: <241481@nixpkgs.nixlore.dev>
References: <241481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241481#issuecomment-1621209666
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabianhjr:
> Seems like that setting hasn't existed / doesn't exist in the module

OK so `mkRenamedOptionModule` only works if the option was present as some point in the module? Or would the error be solved by adding the `to` option to the settings definition? (Because I don't really get how the evaluation could know that a specific option existed in the history of the module but not anymore.)
