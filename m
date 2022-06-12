From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dalle-mini: init at 0.1.0
Date: Sun, 12 Jun 2022 05:37:51 +0000
Message-ID: <177315.r1003545885@nixpkgs.nixlore.dev>
In-Reply-To: <177315@nixpkgs.nixlore.dev>
References: <177315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177315#pullrequestreview-1003545885
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Add `doCheck = false` and a comment that upstream has no tests. As a substitute you should add `pythonImportsCheck`.
