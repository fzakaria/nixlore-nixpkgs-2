From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.9.2 -> 0.9.3
Date: Thu, 16 Mar 2023 14:39:52 +0000
Message-ID: <220997.c1472108294@nixpkgs.nixlore.dev>
In-Reply-To: <220997@nixpkgs.nixlore.dev>
References: <220997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220997#issuecomment-1472108294
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We try to have as many tests as possible to detect breakages when our toolchain changes, for example we might build FerretDB with a newer Golang version than what the upstream tests run with.
Simply disabling all tests is thus discouraged.
