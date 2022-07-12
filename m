From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.apache-airflow: 2.2.4 -> 2.3.3
Date: Tue, 12 Jul 2022 15:59:16 +0000
Message-ID: <181234.c1181946165@nixpkgs.nixlore.dev>
In-Reply-To: <181234@nixpkgs.nixlore.dev>
References: <181234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181234#issuecomment-1181946165
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is upgrading jupytext too, but I cannot find any place where it is used by airflow, unless I am missing something.

Airflow upgrade required update `markdown-it-py` version `2.0.1` -> `2.1.0` which is a dependency of `jupytext` and broke some tests.
All necessary changes were made in the first commit, the second one was resolving an issue from nixpkgs-review
