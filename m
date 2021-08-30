From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slimserver: Installation of third party plugin fails due to missing Zip module
Date: Mon, 30 Aug 2021 10:29:22 +0000
Message-ID: <136161.c908230506@nixpkgs.nixlore.dev>
In-Reply-To: <136161@nixpkgs.nixlore.dev>
References: <136161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136161#issuecomment-908230506
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the package definition probably it just lacks the `perlPackages.Zip` entry in buildInputs? I'll try asap
