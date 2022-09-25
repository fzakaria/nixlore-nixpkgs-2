From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] sage: update test expectations (sympy and ipywidgets upgrades)
Date: Sun, 25 Sep 2022 00:38:35 +0000
Message-ID: <192832.r1119357476@nixpkgs.nixlore.dev>
In-Reply-To: <192832@nixpkgs.nixlore.dev>
References: <192832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192832#pullrequestreview-1119357476
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reviewed the patches and upstream (mainly SageMath and SymPy) discussions.

The changes to SymPy test cases are not obvious, but they happened due to degrees of freedom in symbolic computation and the differences are expected according to upstream conclusion. All changes are adjustment of expected outputs in test cases and no impacts to the packages' functionalities.

Thank you for your effort, @collares!

Reviewed-by: omasanori <omasanori@users.noreply.github.com>
