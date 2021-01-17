From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 0.10.1 -> 1.0.0 (fixes CVE-2021-3028)
Date: Sun, 17 Jan 2021 16:36:30 +0000
Message-ID: <109569.c761840683@nixpkgs.nixlore.dev>
In-Reply-To: <109569@nixpkgs.nixlore.dev>
References: <109569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109569#issuecomment-761840683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now it asks for PyPI package scruf while that actually a test-only dependency. Any ideas how to make it ignore scruf?

I took a look at the setup.py and it should be checkInputs only.
