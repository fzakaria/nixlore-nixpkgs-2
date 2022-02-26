From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlflow: 1.22.0 -> 1.23.1
Date: Sat, 26 Feb 2022 21:16:29 +0000
Message-ID: <162017.c1052626974@nixpkgs.nixlore.dev>
In-Reply-To: <162017@nixpkgs.nixlore.dev>
References: <162017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162017#issuecomment-1052626974
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to maintainer (@tbenst): I think the tests can probably be enabled for this with a small amount of work - namely adding `pytestCheckHook` and disabling the tests targeting optional dependencies we don't include.
