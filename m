From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web does not build on master
Date: Wed, 08 Jun 2022 04:43:59 +0000
Message-ID: <176288.c1149455561@nixpkgs.nixlore.dev>
In-Reply-To: <176288@nixpkgs.nixlore.dev>
References: <176288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176288#issuecomment-1149455561
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it known what caused this issue?

Yes:

* related nixpkgs issue: https://github.com/NixOS/nixpkgs/issues/176127
* nixpkgs commit that introduces this behaviour: https://github.com/NixOS/nixpkgs/commit/e6188b65767b0cbce493dc9724e55ca005284331
* related npm issue: https://github.com/npm/cli/issues/4769
* npm commit that introduced this behaviour: https://github.com/npm/cli/commit/cc6c09431d7fe2db8ac1dc7a707f2dab7a7a1f83
