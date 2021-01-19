From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: check config file syntax at build time
Date: Tue, 19 Jan 2021 16:32:18 +0000
Message-ID: <92929.c762961266@nixpkgs.nixlore.dev>
In-Reply-To: <92929@nixpkgs.nixlore.dev>
References: <92929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92929#issuecomment-762961266
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This seems like a larger problem that should be addressed more generally
> 
> I don't think that's a good idea: you have very specific tools where you sometimes have to hack around on your own (e.g. for the sshd validation I had to generate a temporary keypair in the openssh module), so I don't see how a general approach is really possible.

Sure, we can't standardize to the degree of a specific implementation, but at a high level how can we do things consistently? I think @symphorien has a fantastic point in their comment: https://github.com/NixOS/nixpkgs/pull/92929#discussion_r453223928

If we use that approach as a standard way to approach the problem at least users can have consistent expectations.
