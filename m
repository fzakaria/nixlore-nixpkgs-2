From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: kubernetes: 1.19.5 -> 1.20.1
Date: Thu, 14 Jan 2021 08:32:06 +0000
Message-ID: <109275.c760018848@nixpkgs.nixlore.dev>
In-Reply-To: <109275@nixpkgs.nixlore.dev>
References: <109275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109275#issuecomment-760018848
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rbac` tests are passing now. digging into `dns`. Currently I see this error: 
```
machine1: waiting for success: kubectl get pods -n kube-system | grep 'coredns.*1/1'
machine1 # No resources found in kube-system namespace.
```
