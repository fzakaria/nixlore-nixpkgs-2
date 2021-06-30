From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.parsedatetime: skip impure tests
Date: Wed, 30 Jun 2021 15:03:22 +0000
Message-ID: <128781.c871483275@nixpkgs.nixlore.dev>
In-Reply-To: <128781@nixpkgs.nixlore.dev>
References: <128781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128781#issuecomment-871483275
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you switch to `pytestCheckHook` and disable just the impure tests using `disabledTests`?
> Also, `pythonImportsCheck` would be nice.
> 
> The commit message should be something like `pythonPackages.parsedatetime: skip impure tests`.

Sure thing.  Thanks for the quick review.  Can you refer me to the documentation for pytestCheckHook, disabledTests, and pythonImportsCheck?
