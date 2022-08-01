From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.netlify: 0.4.0 -> 0.6.12
Date: Mon, 01 Aug 2022 11:07:34 +0000
Message-ID: <140460.c1201053397@nixpkgs.nixlore.dev>
In-Reply-To: <140460@nixpkgs.nixlore.dev>
References: <140460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140460#issuecomment-1201053397
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we only use the provider on Linux, I don't mind if it's broken for Darwin. If you want to remove it I'll maintain my version in the org repo, or use the -bin release. Other than that, the provider is still working as expected AFAIK.

Maybe the issue is to have this `terraform-full` package? It was introduced for `terragrunt`, but terragrunt doesn't depend on terraform explicitly anymore. It was also a time when the number of providers was small and still reasonable to download them all.
