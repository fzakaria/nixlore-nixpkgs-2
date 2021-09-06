From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: expose manualPages as a hidden option
Date: Mon, 06 Sep 2021 17:53:37 +0000
Message-ID: <136915.c913791625@nixpkgs.nixlore.dev>
In-Reply-To: <136915@nixpkgs.nixlore.dev>
References: <136915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136915#issuecomment-913791625
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only talking about avoiding rebuilds when `/share/man` hasn't changed, say when you've modified the contents of a shell script in `environment.systemPackages`.
