From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.MDP: reenable tests
Date: Tue, 05 Oct 2021 22:35:27 +0000
Message-ID: <140516.c934954422@nixpkgs.nixlore.dev>
In-Reply-To: <140516@nixpkgs.nixlore.dev>
References: <140516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140516#issuecomment-934954422
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have the missing deps in nixpkgs by now?

joblib and scikit-learn are available in nixpkgs. If scikit-learn is used then the tests will find scipy and use it instead of numpy.
I have shogun ready as a Python module but I need to prepare the PR.

But then the tests may take more time to run so I wasn't too convinced to add them.
