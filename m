From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Tue, 11 Jul 2023 22:08:08 +0000
Message-ID: <179713.c1631572972@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1631572972
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying out if I can remove the `leaveDotGit`, but I keep running into different issues.

Apparently the git hash has changed again. How can this happen, if the revision stays the same? I'm very confused. I'm now at
`sha256-VtaqIgf63t7/o8KSxqYUgPcwj0crxQSTOCbmepx+vPw=`

After removing `leaveDotGit` the build `nix-build -A openocd-rp2040` failed and I wanted to put it back in. But now the build still fails with the same error as without the `leaveDotGit`
```
> fatal: not a git repository (or any of the parent directories): .git
```
Do I have to clean something such that the build starts from a clean slate?
