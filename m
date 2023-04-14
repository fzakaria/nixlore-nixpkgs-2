From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] submitting-changes.chapter.md: explain *why* we have three branches
Date: Fri, 14 Apr 2023 06:35:06 +0000
Message-ID: <225920.rc1166348254@nixpkgs.nixlore.dev>
In-Reply-To: <225920.patch.b3fa79bb8965@nixpkgs.nixlore.dev>
References: <225920@nixpkgs.nixlore.dev> <225920.patch.b3fa79bb8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225920#discussion_r1166348254
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -214,47 +214,87 @@ The last checkbox is fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blo
>  - Hydra builds for master and staging should not be used as testing platform, it’s a build farm for changes that have been already tested.
>  - When changing the bootloader installation process, extra care must be taken. Grub installations cannot be rolled back, hence changes may break people’s installations forever. For any non-trivial change to the bootloader please file a PR asking for review, especially from \@edolstra.
>  
> +### Branches
> +
> +The nixpkgs repo has three major branches: `master`, `staging`, and
> +`staging-next`.

```suggestion
The `nixpkgs` repository has three major branches:
- `master`
- `staging`
- `staging-next`
```

To better distinguish Nixpkgs the project and `nixpkgs` the GitHub repository. I'm a bit annoying here because people constantly confuse different concepts and I think we should use more signaling to help avoid that.
