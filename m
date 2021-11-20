From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: fix build on darwin
Date: Sat, 20 Nov 2021 04:01:29 +0000
Message-ID: <146715.c974588659@nixpkgs.nixlore.dev>
In-Reply-To: <146715@nixpkgs.nixlore.dev>
References: <146715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146715#issuecomment-974588659
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get “Nothing to be built.” when trying to run `nixpkgs-review` on aarch64-darwin. Seems to work fine when I specify `--system x86_64-darwin`.

```
2 packages built:
apache-airflow python38Packages.apache-airflow
```
