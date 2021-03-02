From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 1.17.1 -> 1.18.0
Date: Tue, 02 Mar 2021 13:59:01 +0000
Message-ID: <114797.r601842887@nixpkgs.nixlore.dev>
In-Reply-To: <114797@nixpkgs.nixlore.dev>
References: <114797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114797#pullrequestreview-601842887
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114797#issuecomment-788927325)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114797]$ ./results/minikube/bin/minikube version
minikube version: v1.18.0
commit: v1.18.0
ew/pr-114797]$ ./results/minikube/bin/minikube status
🤷  Profile "minikube" not found. Run "minikube profile list" to view all profiles.
👉  To start a cluster, run: "minikube start"
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
