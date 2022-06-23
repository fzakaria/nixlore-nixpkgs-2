From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zchaff: 2004.5.13 -> 2007.3.12, fix coqPackages.smtcoq
Date: Thu, 23 Jun 2022 02:56:19 +0000
Message-ID: <176321.c1163867462@nixpkgs.nixlore.dev>
In-Reply-To: <176321@nixpkgs.nixlore.dev>
References: <176321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176321#issuecomment-1163867462
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildInputs`, `nativeBuildInputs` and cmake flags differed enough that copying the definition wholesale would be more maintainable.
