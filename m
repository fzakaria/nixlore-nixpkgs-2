From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sat, 13 Nov 2021 23:23:21 +0000
Message-ID: <145795.c968174078@nixpkgs.nixlore.dev>
In-Reply-To: <145795@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#issuecomment-968174078
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > is it worth leaving 3.5.1 as the default version?
> 
> Besides fixing the `etcd` tests would need to make sure it works with everything else that depends on it, e.g. the kubernetes modules.



> > is it worth leaving 3.5.1 as the default version?
> 
> Besides fixing the `etcd` tests would need to make sure it works with everything else that depends on it, e.g. the kubernetes modules.

Hmm, this will be a little rabbit hole.

Can I set package on tests and make it test the latest release?

Any tip with 3.5.1 build?
