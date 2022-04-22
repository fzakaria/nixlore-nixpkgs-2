From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Fri, 22 Apr 2022 07:41:41 +0000
Message-ID: <168175.c1106115547@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1106115547
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * inconsistent regex behavior:

since the regex input is (should be) fully escaped in this PR there shouldn't be any behavioural differences. might be worth checking that `escapeRegex` correctly handles all metacharacters though
