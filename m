From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonImportsCheckPhase: run {pre,post}PythonImportsCheck
Date: Fri, 23 Apr 2021 07:17:31 +0000
Message-ID: <120300.c825448199@nixpkgs.nixlore.dev>
In-Reply-To: <120300@nixpkgs.nixlore.dev>
References: <120300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120300#issuecomment-825448199
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO, a better patch would be to fix that ordering issue, rather than possible running `preCheck` multiple times, or adding yet another pre* phase.

That doesn't fully solve the problem since there are packages without a `checkPhase` but with a `pythonImportsCheckPhase`.
