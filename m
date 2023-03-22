From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 01:15:13 +0000
Message-ID: <222376.c1478789093@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478789093
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Scalr is a special case here because Scalr will almost certainly never be in the official registry due to the fact that they compete with Terraform Cloud.
> 
> Every provider that can't or won't publish on the official registry is a "special case". Doesn't change the fact that each one we add is a maintenance burden and once we add one we have no grounds to reject others.

I've been experimenting with handling GitHub as a source, I think I have something that won't be completely unmaintainable. Let me finish this up and I'll post it for comments.
