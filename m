From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.3.0 -> 6.6.0
Date: Mon, 28 Sep 2020 19:09:26 +0000
Message-ID: <98937.r497819293@nixpkgs.nixlore.dev>
In-Reply-To: <98937@nixpkgs.nixlore.dev>
References: <98937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98937#pullrequestreview-497819293
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM from linux PoV

```
https://github.com/NixOS/nixpkgs/pull/98937
1 package failed to build:
virt-manager-qt

24 packages built:
collectd collectd-data docker-machine-kvm docker-machine-kvm2 gnome3.gnome-boxes haskellPackages.libvirt-hs libvirt libvirt-glib libvmi minikube minishift python37Packages.libvirt python38Packages.libvirt rubyPackages.ruby-libvirt rubyPackages_2_5.ruby-libvirt rubyPackages_2_7.ruby-libvirt terraform-full terraform-providers.libvirt terraform_0_11-full terragrunt virt-manager virt-top virt-viewer virtlyst
```
would like darwin to review as well @NixOS/darwin-maintainers

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
