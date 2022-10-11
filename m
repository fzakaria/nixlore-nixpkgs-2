From: "qjoly" <qjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devspace: 5.18.5 --> 6.1.1
Date: Tue, 11 Oct 2022 06:26:04 +0000
Message-ID: <195388.c1274145996@nixpkgs.nixlore.dev>
In-Reply-To: <195388@nixpkgs.nixlore.dev>
References: <195388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195388#issuecomment-1274145996
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/loft-sh/devspace/releases/tag/v6.0.0 says this has a breaking change so I am not sure if I want to merge this per [criteria for backporting changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes). You can always use an [overlay](https://nixos.wiki/wiki/Overlays) / use the package from unstable if you are on 22.05.
> 
> (And yeah as ofborg says you need to target release-22.05 branch if you wish to make changes to 22.05)

But without this update, we lose features like the webui (one of the best advantages of using devspace) :cry: 

```bash
INFO[0503] Pushing image to registry.thebidouilleur.xyz/thebidouilleur:lhBlBCQ 
INFO[0507] Pushed image to 1 destinations               
[done] √ Done building image             
[done] √ Done processing image 'registry.thebidouilleur.xyz/thebidouilleur'
[info]   Execute '/home/kiko/.devspace/bin/helm upgrade thebidouilleur --namespace devspace --values /tmp/3844846465 --install component-chart --repo https://charts.devspace.sh --repository-config='' --version 0.8.4 --kube-context homekube'
[done] √ Deployed helm chart (Release revision: 2)                            
[done] √ Successfully deployed thebidouilleur with helm                       
[warn]   Couldn't start UI server: download ui: download ui tar ball: Couldn't find ui in github release v5.18.5 at url https://github.com/loft-sh/devspace/releases/tag/v5.18.5
```
