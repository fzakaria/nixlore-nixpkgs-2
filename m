From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: mark major version 12 through 16 as EOL
Date: Fri, 29 Apr 2022 01:47:32 +0000
Message-ID: <170827.c1112807773@nixpkgs.nixlore.dev>
In-Reply-To: <170827@nixpkgs.nixlore.dev>
References: <170827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170827#issuecomment-1112807773
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg fails because the Darwin variants of openjdk don't pass `version`.
I wonder whether https://www.azul.com/products/azul-support-roadmap/ always coincides with https://endoflife.date/java. If not, would it make more sense to extend `meta` by `knownVulnerabilities` for each of the EOL versions separately?
cc @tricktron @marsam
