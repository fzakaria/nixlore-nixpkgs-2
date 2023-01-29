From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Sun, 29 Jan 2023 22:03:38 +0000
Message-ID: <208446.c1407781708@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1407781708
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the PR you're handling everything ok (sorry for delay, was on holidays), you just need to move the R dependencies to `propagatedBuildInputs` from `nativeBuildInputs`.
