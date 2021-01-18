From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Mon, 18 Jan 2021 16:37:02 +0000
Message-ID: <104920.c762358360@nixpkgs.nixlore.dev>
In-Reply-To: <104920@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#issuecomment-762358360
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. I removed the `withDoc` input as my initial intent was just disabling documentation generation when cross compiling because asciidoc package does not work well with cross compilation and I'm tired of explaining my choices. So let's just remove this from the user perspective as I'm sure nobody never bothered using it explicitly. This removes the broken combination : running tests + no documentation generation so everything is good.
The package builds both for native and cross compilation, package's tests pass, I added a NixOS test. Hopefully we can get back to trivial automatic updates after this, finally.
