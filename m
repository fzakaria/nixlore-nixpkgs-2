From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spectral-cube: add missing dependencies
Date: Tue, 31 Aug 2021 19:28:03 +0000
Message-ID: <136295.c909540804@nixpkgs.nixlore.dev>
In-Reply-To: <136295@nixpkgs.nixlore.dev>
References: <136295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136295#issuecomment-909540804
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunately another one of those cases where even `pythonImportsCheck` wouldn't have helped catch this, because the missing requirements are presumably supplied by the `checkInputs`, masking the problem.
