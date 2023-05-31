From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] python310Packages.pyradiomics: init at 3.1.0
Date: Wed, 31 May 2023 01:44:57 +0000
Message-ID: <235100.c1569367775@nixpkgs.nixlore.dev>
In-Reply-To: <235100@nixpkgs.nixlore.dev>
References: <235100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235100#issuecomment-1569367775
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* to fix all test_features.py failures, you can add `name="pyradiomics"` to fetchFromGitHub. the reason is the pyradiomics makes some assumption on where it saves the files. fetchFromGitHub will default to /build/source instead of /build/pyradiomics.
* there is no need to `cd tests`. you can just rm -rf radiomics, as it doesn't contain c extension.
