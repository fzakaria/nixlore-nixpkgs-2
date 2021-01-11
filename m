From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Mon, 11 Jan 2021 20:32:04 +0000
Message-ID: <104225.c758205441@nixpkgs.nixlore.dev>
In-Reply-To: <104225@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#issuecomment-758205441
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on master:
```
$ nix-shell -E 'with import ./. {}; mkShell { nativeBuildInputs = [ kubectl ]; }'
these paths will be fetched (7.96 MiB download, 41.76 MiB unpacked):
  /nix/store/hzpna3nl2pq784kxj6582jcbhj6ja12j-kubectl-1.19.5
copying path '/nix/store/hzpna3nl2pq784kxj6582jcbhj6ja12j-kubectl-1.19.5' from 'https://cache.nixos.org'...

[nix-shell:~/projects/nixpkgs]$ kubectl
alpha          auth           convert        diff           get            plugin         scale          wait
annotate       autoscale      cordon         drain          kustomize      port-forward   set
api-resources  certificate    cp             edit           label          proxy          taint
api-versions   cluster-info   create         exec           logs           replace        top
apply          completion     delete         explain        options        rollout        uncordon
attach         config         describe       expose         patch          run            version
```
