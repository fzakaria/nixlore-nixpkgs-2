From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Fri, 02 Jun 2023 08:16:32 +0000
Message-ID: <235081.c1573341397@nixpkgs.nixlore.dev>
In-Reply-To: <235081@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#issuecomment-1573341397
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my perspective, we (PDT) do need to maintain python envs which contain airflow alongside a large subset of python3Packages. So even though it's currently broken, we'd prefer to keep the scaffolding in place to have it in python3Packages again when it's fixed.

However I do see the arguments on the other side, so I won't stand in the way of this change (we'll just maintain non-broken versions in python3Packages internally ourselves going forward).
