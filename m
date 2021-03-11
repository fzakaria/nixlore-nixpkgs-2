From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Thu, 11 Mar 2021 18:53:37 +0000
Message-ID: <99198.c796964351@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-796964351
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry to bring it here, if you have something to say from your experience please share your thoughts here:  https://discourse.nixos.org/t/public-cloud-infrastructure-people-whats-you-workflow-with-terraform-terragrunt-providers/11669/4

for a couple of months trying to use nixos provided terraform and providers i faced multiple issues contributing to many people infra projects, like:
* figuring out how to configure tf in nixos to install only needed providers and not to install all of them
* issues mentioned in this pr
* figuring out how to pin the tf version (i tried to overlay 0.14.4 and it failed to build, i did not look into it too deeply)
* nixos built providers, which might be not always up to date

also tf 0.14 introduced a lock file to keep providers versions/hashes consistent for all contributors in repo, in case of nixos providers these hashes would be different, meaning we can't use this lock file in the same repo, me NixOS user and other engineers.

again, i might using it all wrong, please share your workflow if my attitude towards nixos tf and providers are rather wrong.

and yeah, just wondering what is the use case to manage/build providers in nixos, rather than using hashicorp ones? (that might be due to nixos source model, if that's the case I could not agree more).

but for me, it brings much more inconvenience (maybe due to my workflow).
