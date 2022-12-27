From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-various,calicoctl,confd-calico: init at 3.24.5
Date: Tue, 27 Dec 2022 15:43:38 +0000
Message-ID: <203932.r1230785221@nixpkgs.nixlore.dev>
In-Reply-To: <203932@nixpkgs.nixlore.dev>
References: <203932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203932#pullrequestreview-1230785221
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Version for some of the tools is not printed correctly. For instance,
```
[azahi@eonwe:~/.cache/nixpkgs-review/pr-203932-3]$ ./results/calicoctl/bin/calicoctl version
Client Version:
Git commit:
Unable to detect installed Calico version
```

I'm guessing this is because of missing `ldflags`. It's a minor nitpick and we can ignore this. Other than that LGTM.

Reviewed-by: azahi <azahi@users.noreply.github.com>
