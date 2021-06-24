From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] pythonPackages.certifi: does not support python2
Date: Thu, 24 Jun 2021 10:47:11 +0000
Message-ID: <127563.c867535756@nixpkgs.nixlore.dev>
In-Reply-To: <127563@nixpkgs.nixlore.dev>
References: <127563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127563#issuecomment-867535756
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/nixops-committers This effectively prevents nixops from being built on 21.05.
> 
> ```
> ❯ nom-build -A nixops
> error: certifi-2021.05.30 not supported for interpreter python2.7
> (use '--show-trace' to show detailed location information)
> ```

Just ran into this. What do you think is the solution to this, other than wait until NixOps 2.0 is released?
