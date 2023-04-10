From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.41.2 -> 2.0.0-rc.1
Date: Mon, 10 Apr 2023 18:12:43 +0000
Message-ID: <225530.c1502137852@nixpkgs.nixlore.dev>
In-Reply-To: <225530@nixpkgs.nixlore.dev>
References: <225530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225530#issuecomment-1502137852
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a pre-release, so we probably don't want to merge that.
> 
> https://github.com/fluxcd/flux2/releases does not flag pre-releases as, well, pre-releases, which @r-ryantm relies on :/

I may be wrong, but I understood that RC part was only for azure things, from this snippet:

```
In addition, RC.1 comes with support for auth with Azure Workload Identity when pulling OCI artifacts from ACR and when decrypting secret with Azure Vault. Also, Bootstrap for GitLab was extended with support for generating [GitLab Deploy Tokens](https://fluxcd.io/flux/installation/#gitlab-and-gitlab-enterprise).
````

EDIT: No problem to me if we wait for a second release.
