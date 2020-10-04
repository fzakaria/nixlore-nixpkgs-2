From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.blessed: 1.15.0 -> 1.17.10
Date: Sun, 04 Oct 2020 21:39:56 +0000
Message-ID: <98886.r501661731@nixpkgs.nixlore.dev>
In-Reply-To: <98886@nixpkgs.nixlore.dev>
References: <98886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98886#pullrequestreview-501661731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/98886
3 packages failed to build:
python37Packages.myfitnesspal python37Packages.optuna python38Packages.myfitnesspal

16 packages built:
awsebcli mailman-web python27Packages.blessed python37Packages.blessed python37Packages.dask-xgboost python37Packages.datatable python37Packages.django-q python37Packages.hyperkitty python37Packages.mailman-web python37Packages.xgboost python38Packages.blessed python38Packages.dask-xgboost python38Packages.datatable python38Packages.django-q python38Packages.hyperkitty python38Packages.xgboost
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
