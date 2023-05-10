From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libclc: 15.0.7 -> 16.0.3; fix cross
Date: Wed, 10 May 2023 18:26:55 +0000
Message-ID: <231107.c1542628563@nixpkgs.nixlore.dev>
In-Reply-To: <231107@nixpkgs.nixlore.dev>
References: <231107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231107#issuecomment-1542628563
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR rebuilds a lot of packages which means we must target staging. Please follow the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) to not potentially ping a lot of people.

The only direct rebuild is mesa, and my understanding is that mesa rebuilds do not have to go through staging.  Regardless, this isn't urgent, so I will change the branch.
