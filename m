From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes: certmgr.service fails on pre start because of legacy Common Name field
Date: Mon, 24 Aug 2020 10:45:24 +0000
Message-ID: <96083.c679053771@nixpkgs.nixlore.dev>
In-Reply-To: <96083@nixpkgs.nixlore.dev>
References: <96083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96083#issuecomment-679053771
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely due to the go version bump, the same thing happened with the acme test: https://github.com/NixOS/nixpkgs/pull/96149
