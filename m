From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: Build emacs packages on Hydra
Date: Tue, 29 Nov 2022 12:45:36 +0000
Message-ID: <188110.c1330599802@nixpkgs.nixlore.dev>
In-Reply-To: <188110@nixpkgs.nixlore.dev>
References: <188110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188110#issuecomment-1330599802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, it looks to me like Emacs is the only ecosystem in nixpkgs to ever care about evaluation performance like this.
> Every other extensible editor ecosystem has recurseIntoAttrs set to true on their respective package sets.

nodePackages is not recursed into because of performance reasons and all other editors do not have 5000+ packages otherwise the same would apply to them.
