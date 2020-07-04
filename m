From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cq-editor: fix build
Date: Sat, 04 Jul 2020 16:10:50 +0000
Message-ID: <91489.c653784110@nixpkgs.nixlore.dev>
In-Reply-To: <91489@nixpkgs.nixlore.dev>
References: <91489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91489#issuecomment-653784110
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer, I see you added toml to pylint's nativeBuildInputs in [27f0dab](https://github.com/NixOS/nixpkgs/commit/27f0dabfbfbc15a4233827f08fa36e725f27ca54). I think it needs to be propagated due to the errors in #91484 and https://github.com/PyCQA/pylint/blob/a73585740398052ccd6c67d33869d9049a27e8c7/pylint/__pkginfo__.py#L43 so I've done that in this PR. Is that OK?

Yea, this is more correct.

Thought the toml package was needed just for reading a `pyproject.toml` or something during setup
