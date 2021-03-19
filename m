From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.percol: python3 support
Date: Fri, 19 Mar 2021 16:15:57 +0000
Message-ID: <115729.c802948576@nixpkgs.nixlore.dev>
In-Reply-To: <115729@nixpkgs.nixlore.dev>
References: <115729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115729#issuecomment-802948576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 I've added pytest for cmigemo. percol didn't have tests, so I added pythonImportsCheck.

pythonImportsCheck can be added to all python packages even if running tests. They make sure the python package can be imported which is important that all required packages are there even without checkInputs.

Also sorry for letting you wait. There are just to many PRs and to little time.
