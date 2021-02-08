From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-multihash: 1.0.0 -> 2.0.1
Date: Mon, 08 Feb 2021 20:37:51 +0000
Message-ID: <112433.r585901397@nixpkgs.nixlore.dev>
In-Reply-To: <112433@nixpkgs.nixlore.dev>
References: <112433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112433#pullrequestreview-585901397
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `variants` seems no longer be a [requirement](https://github.com/multiformats/py-multihash/blob/master/setup.py#L14-L18) 
- Please check if it's possible to switch to `pytestCheckHook`
- Please use the new naming convention
  - `pytestcov` -> `pytest-cov`
  - `pytestrunner`-> `pytest-runner`
