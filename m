From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bigeye-cli: init at 0.3.42
Date: Thu, 14 Sep 2023 00:55:52 +0000
Message-ID: <255043.c1718499102@nixpkgs.nixlore.dev>
In-Reply-To: <255043@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043#issuecomment-1718499102
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now I get
> 
> ```
> ModuleNotFoundError: No module named 'poetry'
> ```
> 
> Is there a way to automate installing all deps?

You need to add `poetry-core` to `nativeBuildInputs`.
