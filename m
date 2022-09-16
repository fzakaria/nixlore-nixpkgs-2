From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Fri, 16 Sep 2022 10:41:21 +0000
Message-ID: <188575.c1249211114@nixpkgs.nixlore.dev>
In-Reply-To: <188575@nixpkgs.nixlore.dev>
References: <188575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575#issuecomment-1249211114
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgadmin 6.13 [does not support flask 2.2](https://redmine.postgresql.org/issues/7651).
The PR therefore now includes an override and was rebased on current master
