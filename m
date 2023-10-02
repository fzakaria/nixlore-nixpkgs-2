From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport aws-sdk-cpp fix to 23.05
Date: Mon, 02 Oct 2023 02:07:34 +0000
Message-ID: <256102.c1742310706@nixpkgs.nixlore.dev>
In-Reply-To: <256102@nixpkgs.nixlore.dev>
References: <256102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256102#issuecomment-1742310706
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra can you restore this branch? Deleting the branch causes the following command to fail:

```
nix flake lock --override-input nix github:NixOS/nix/2.18.0
```
