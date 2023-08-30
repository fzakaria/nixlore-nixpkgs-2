From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: freeform options
Date: Wed, 30 Aug 2023 04:14:20 +0000
Message-ID: <250538.rc1309617023@nixpkgs.nixlore.dev>
In-Reply-To: <250538.patch.b07ce6f8994f@nixpkgs.nixlore.dev>
References: <250538@nixpkgs.nixlore.dev> <250538.patch.b07ce6f8994f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250538#discussion_r1309617023
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -149,6 +149,73 @@
> [...]
> +| authorization-mode       | RBAC,Node                            | AlwaysAllow       |
> +| enable-admission-plugins | ... *                                | <unset>           |
> +| etcd-servers             | http://127.0.0.1:2379                | <unset>           |
> +| runtime-config           | authentication.k8s.io/v1beta1=true   | <unset>           |
> +| service-account-issuer   | https://kubernetes.default.svc       | <unset>           |
> +| service-cluster-ip-range | 10.0.0.0/24                          | <unset>           |
> +
> +\* NamespaceLifecycle,LimitRanger,ServiceAccount,ResourceQuota,DefaultStorageClass,DefaultTolerationSeconds,NodeRestriction

Unclear what this line is trying to convey
