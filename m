From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: remove dropin.cache files
Date: Tue, 24 May 2022 17:57:01 +0000
Message-ID: <174239.c1136266575@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239#issuecomment-1136266575
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this means it's actually `withPackages` job to write the file in the first place, instead of the job of each individual Python package?

That's definitely something we could consider doing in the future. The same could happen when e.g. `buildPythonApplication` is used.
