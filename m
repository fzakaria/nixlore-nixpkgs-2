From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sun, 04 Dec 2022 16:14:22 +0000
Message-ID: <197222.c1336454497@nixpkgs.nixlore.dev>
In-Reply-To: <197222@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#issuecomment-1336454497
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I just discovered that the required environment variables are not passed to the test runner, so the tests rely on the pre-compiled libraries. Do you happen to know how should I do it? I never quite wrapped my head around hooks and such, and simply exporting the variables as part of the preCheck phase does not seem to be of any help (here is a draft):

Wouldn't that mean the test runner ignores any environment variables provided? It sounds like a problem in the test runner or the wrapped scripts blocked the import of the external environment variables.
