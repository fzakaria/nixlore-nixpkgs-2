From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Mon, 29 Nov 2021 03:16:22 +0000
Message-ID: <147307.c981253195@nixpkgs.nixlore.dev>
In-Reply-To: <147307@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#issuecomment-981253195
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two tests are failing
> 
> ```
> FAILED tests/test_servefile.py::test_https - requests.exceptions.ConnectionEr...                                                                                                            FAILED tests/test_servefile.py::test_https_big_download - requests.exceptions... 
> ```

Hmm I'm not seeing that. What platform are you on? Also is this with build sandboxing enabled?
