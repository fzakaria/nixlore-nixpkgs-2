From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailman: refactor package structure
Date: Sun, 01 May 2022 16:33:43 +0000
Message-ID: <170797.c1114279538@nixpkgs.nixlore.dev>
In-Reply-To: <170797@nixpkgs.nixlore.dev>
References: <170797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170797#issuecomment-1114279538
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting some energy towards mailman!

I don't think we need to share the package set between mailman and mailman-web, because they're independent services that communicate over a REST API.  It's incidental that they're even both written in the same language.  A change I've always meant to make was separating `pythonEnv` into ones for Mailman and malman-web for that reason.  What do you think?
