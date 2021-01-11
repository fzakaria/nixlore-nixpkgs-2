From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Mon, 11 Jan 2021 11:42:30 +0000
Message-ID: <104920.c757897840@nixpkgs.nixlore.dev>
In-Reply-To: <104920@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#issuecomment-757897840
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed `python3` from buildInputs to nativeBuildInputs as it is only used at build-time for the documentation generation.
I did not notice this earlier because documentation generation is disabled for now (because of asciidoc).

Please see my comment in the review for "asciidoc ? null" and the assertion.
