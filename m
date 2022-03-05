From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cozy-drive: 3.30.1 -> 3.32.0
Date: Sat, 05 Mar 2022 13:36:44 +0000
Message-ID: <162870.rc820104547@nixpkgs.nixlore.dev>
In-Reply-To: <162870.patch.9908fd3116ab@nixpkgs.nixlore.dev>
References: <162870@nixpkgs.nixlore.dev> <162870.patch.9908fd3116ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162870#discussion_r820104547
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25053,6 +25053,8 @@ with pkgs;
>  
>    cozy-drive = callPackage ../applications/networking/cozy-drive {};
>  
> +  cozy-drive = callPackage ../applications/networking/cozy-drive {};
> +

We only need to keep one of them, right?

```suggestion
  cozy-drive = callPackage ../applications/networking/cozy-drive {};

```

---

*Hmmm... If you are not that familiar with `git`, maybe **next time** you can just create a new branch from latest `master` and add your changes there (instead of continue working on the branch made for old pull requests then try to pull the upstream changes), so the new PR won't be messed up if old PRs are merged via `squash and merge` or `rebase and merge`.*
