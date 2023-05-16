From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Tue, 16 May 2023 22:01:46 +0000
Message-ID: <223056.c1550410976@nixpkgs.nixlore.dev>
In-Reply-To: <223056@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#issuecomment-1550410976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only blocker of this PR is the fact that the licenses for the two python dependencies is unknown.
I asked the maintainer for clarification but I had no answer... Hence it seems that is is not feasible/legit to add those packages to nixpkgs.

Relevant issues:
- https://github.com/ms-jpq/pynvim_pp/issues/4
- https://github.com/ms-jpq/std2/issues/2
