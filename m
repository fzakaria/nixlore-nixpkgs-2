From: "qmonnet" <qmonnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Mon, 16 Jan 2023 13:49:04 +0000
Message-ID: <188280.c1384088517@nixpkgs.nixlore.dev>
In-Reply-To: <188280@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#issuecomment-1384088517
X-GitHub-Login: qmonnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Follow-up] @flokli Hi, the PR to upstream the changes from the cilium fork has been merged a few weeks ago (https://github.com/sphinx-contrib/openapi/pull/127), and a new tag has been created for sphinx/openapi (https://github.com/sphinx-contrib/openapi/releases/tag/0.8.0), so you probably want to revert to that source. We probably won't keep the cilium/ fork forever.
