From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Fri, 23 Jun 2023 13:41:34 +0000
Message-ID: <235081.c1604303530@nixpkgs.nixlore.dev>
In-Reply-To: <235081@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#issuecomment-1604303530
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try 

```nix
  (apache-airflow.pythonPackages.apache-airflow.override {
    enabledProviders = [ "http" ];
  })
```
