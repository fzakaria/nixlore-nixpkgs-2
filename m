From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-rerunfailures: 9.1.1 -> 10.1
Date: Sun, 04 Jul 2021 10:11:10 +0000
Message-ID: <129179.c873559375@nixpkgs.nixlore.dev>
In-Reply-To: <129179@nixpkgs.nixlore.dev>
References: <129179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-873559375
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the build failures reported by the bot in https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-873495156 seem to be caused by this change:

> 10 packages failed to build:
> 
>   * [opsdroid](https://gist.github.com/38741af072ad07f6ef214ddea3c21cbd)

Same failure on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [pepper](https://gist.github.com/40f5c91ea0d6a33373ebc2d57b69cbf7)

Marked as broken on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [python38Packages.dask-jobqueue](https://gist.github.com/b7e36340347926927dedd9e1b00eb0a1)

Marked as broken on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [python38Packages.dask-xgboost](https://gist.github.com/1316a116e97962a711234af5b75b3b8e)

Marked as broken on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [python38Packages.ibm-watson](https://gist.github.com/dba91ecd98065e29fc711398a73eb7d9)

Same failure on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [python38Packages.rl-coach](https://gist.github.com/e2d5b09eec2b7b7b12e2ff3ff7182329)

Marked as broken on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [python39Packages.dask-jobqueue](https://gist.github.com/acefdb368b32076a1a3c3545e268c5eb)

Marked as broken on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [python39Packages.dask-xgboost](https://gist.github.com/e6ed21910dff56fdbf616a78fa305844)

Marked as broken on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [python39Packages.ibm-watson](https://gist.github.com/c18d44491b92011833aa3c8145b9e5f3)

Same failure on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

>   * [python39Packages.rl-coach](https://gist.github.com/c10c00604b4d395b9e4473f47b751bdd)

Marked as broken on current `master` (ee9047870dd7be3cb8160c46bbf27e12eabc27c3).

The build failures of packages not marked as broken all seem to come down to `python3Packages.ibm-cloud-sdk-core` failing its own tests.
