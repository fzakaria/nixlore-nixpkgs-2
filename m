From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-osc: init at 1.7.7
Date: Fri, 24 Sep 2021 06:52:52 +0000
Message-ID: <139252.r762743541@nixpkgs.nixlore.dev>
In-Reply-To: <139252@nixpkgs.nixlore.dev>
References: <139252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139252#pullrequestreview-762743541
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo contains [tests](https://github.com/attwad/python-osc/tree/master/pythonosc/test). They are part of the releases on GitHub (-> use `fetchFromGitHub` instead of `fetchPypi`).

Could you check if those can be executed?
