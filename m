From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flannel: 0.13.0 -> 0.15.1
Date: Sat, 11 Dec 2021 13:51:20 +0000
Message-ID: <149437.c991651177@nixpkgs.nixlore.dev>
In-Reply-To: <149437@nixpkgs.nixlore.dev>
References: <149437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149437#issuecomment-991651177
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the same test failure on a previous PR. https://github.com/NixOS/nixpkgs/pull/149303

This call never finishes in either of the RBAC tests on x86-64_linux:

```
waiting for success: kubectl exec -ti kubectl -- kubectl get pods
```

Interestingly, I can not find such failures in Hydra.
