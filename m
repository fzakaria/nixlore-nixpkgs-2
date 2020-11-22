From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Sun, 22 Nov 2020 17:35:16 +0000
Message-ID: <99198.c731782070@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-731782070
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> guys, maybe you can point me what i'm missing here:

```
    helm = {
      source = "nixpkgs/kubernetes"
    }
```
I'm pretty sure you want that to be `kubernetes = {`
