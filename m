From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.graphviz: 0.10.1 -> 0.14.1
Date: Thu, 27 Aug 2020 20:40:26 +0000
Message-ID: <96451.r477064743@nixpkgs.nixlore.dev>
In-Reply-To: <96451@nixpkgs.nixlore.dev>
References: <96451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96451#pullrequestreview-477064743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
failures are broken on master, and look unrelated

```
https://github.com/NixOS/nixpkgs/pull/96451
10 packages failed to build:
bareos beets python37Packages.dask-xgboost python37Packages.ibis-framework python37Packages.optuna python37Packages.pyro-ppl python37Packages.xgboost python38Packages.dask-xgboost python38Packages.pyro-ppl python38Packages.xgboost

42 packages built:
ceph ceph-client flexget libceph mnemosyne python27Packages.graphviz python27Packages.mxnet python27Packages.objgraph python27Packages.prov python27Packages.pydotplus python37Packages.cherrypy python37Packages.graphviz python37Packages.heudiconv python37Packages.mxnet python37Packages.nipype python37Packages.objgraph python37Packages.prov python37Packages.pyalgotrade python37Packages.pydotplus python37Packages.pysonos python37Packages.soco python37Packages.streamz python37Packages.ws4py python37Packages.xdot python37Packages.zerobin python38Packages.cherrypy python38Packages.graphviz python38Packages.mxnet python38Packages.nipype python38Packages.objgraph python38Packages.prov python38Packages.pyalgotrade python38Packages.pydotplus python38Packages.pysonos python38Packages.soco python38Packages.streamz python38Packages.ws4py python38Packages.xdot python38Packages.zerobin sabnzbd sambaFull tribler
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
