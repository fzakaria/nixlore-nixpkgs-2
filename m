From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.netlify: 0.4.0 -> 0.6.12
Date: Mon, 01 Aug 2022 21:30:39 +0000
Message-ID: <140460.c1201743769@nixpkgs.nixlore.dev>
In-Reply-To: <140460@nixpkgs.nixlore.dev>
References: <140460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140460#issuecomment-1201743769
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the issue is to have this `terraform-full` package? It was introduced for `terragrunt`, but terragrunt doesn't depend on terraform explicitly anymore. It was also a time when the number of providers was small and still reasonable to download them all.

Yeah, with the number of providers we have `terraform-full` likely isn't that useful to anyone. If we drop it broken providers aren't really much of an issue, and we can switch to using `terraform.passthru.full` for testing the updates on ofborg.

I'll open a PR for this soon.

https://github.com/NixOS/nixpkgs/pull/184649
