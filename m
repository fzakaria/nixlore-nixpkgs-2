From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.radon: init at 5.1.0
Date: Wed, 25 Jan 2023 21:59:17 +0000
Message-ID: <187154.c1404281052@nixpkgs.nixlore.dev>
In-Reply-To: <187154@nixpkgs.nixlore.dev>
References: <187154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187154#issuecomment-1404281052
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has switched `checkInputs` to `nativeCheckInputs` to satisfy the recent tree-wide change (#206742)! It also adds changelog links, and specifies `format = "setuptools";` explicitly for both packages.
