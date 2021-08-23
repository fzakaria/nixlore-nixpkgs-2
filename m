From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-filter-subpackage: move pytestCheckHook to checkInputs
Date: Mon, 23 Aug 2021 09:25:41 +0000
Message-ID: <133497.c903596775@nixpkgs.nixlore.dev>
In-Reply-To: <133497@nixpkgs.nixlore.dev>
References: <133497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133497#issuecomment-903596775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fix unnecessarily propagating pytestCheckHook in python3Packages.pytest-filter-subpackage.

This is actually a hard bug and causes weird errors down the line. Good that you found it.
