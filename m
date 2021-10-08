From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman machine VM fails to start on MacOS due to gvproxy runtime path resolution
Date: Fri, 08 Oct 2021 23:35:22 +0000
Message-ID: <141041.c939178983@nixpkgs.nixlore.dev>
In-Reply-To: <141041@nixpkgs.nixlore.dev>
References: <141041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141041#issuecomment-939178983
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commentary for future searchers:

Having fixed the problem above, https://github.com/containers/podman/issues/11837#issuecomment-932737155 gave me the solution to solve:
```txt
Error: error preparing container <> for attach: error configuring network namespace for container <>: error adding pod <> to CNI network "podman": unexpected end of JSON input
```
