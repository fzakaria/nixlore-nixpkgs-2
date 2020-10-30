From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.logging-effect: fix dependency resolution
Date: Fri, 30 Oct 2020 19:12:14 +0000
Message-ID: <98205.c719745104@nixpkgs.nixlore.dev>
In-Reply-To: <98205@nixpkgs.nixlore.dev>
References: <98205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98205#issuecomment-719745104
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution is actually to downgrade logging-effect to v1.3.10. Overriding unliftio-core is problematic because other packages might be using the newer version. But I don't know enough of the haskell ecosystem to fix that.
