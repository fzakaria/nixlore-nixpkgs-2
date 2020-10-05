From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iconnconfig: init at 0.5.2-beta
Date: Mon, 05 Oct 2020 10:32:26 +0000
Message-ID: <99598.c703546379@nixpkgs.nixlore.dev>
In-Reply-To: <99598@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598#issuecomment-703546379
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be a problem with fetching your Git repository:
> 
> ```
> Unable to checkout refs/tags/0.5.2-beta from https://codeberg.org/dehnhardt/IConnConfig.
> ```
> 
> Result of `nixpkgs-review pr 99608`:
> 
> ```
> 1 package failed to build:
> iconnconfig
> ```

Added missing "v" prefix to fetchGit
