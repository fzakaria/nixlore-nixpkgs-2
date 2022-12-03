From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vector: 0.25.1 -> 0.25.2
Date: Sat, 03 Dec 2022 03:13:08 +0000
Message-ID: <204127.rc1038670981@nixpkgs.nixlore.dev>
In-Reply-To: <204127.rc1038318787@nixpkgs.nixlore.dev>
References: <204127@nixpkgs.nixlore.dev> <204127.rc1038318787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204127#discussion_r1038670981
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
> @@ -44,7 +44,7 @@ rustPlatform.buildRustPackage {
>      hash = "sha256-7iYiSO966o0M9M0ijGCpuRVRgus+tURLBN9S5lPDRb8=";

```
nix-prefetch-git --url https://github.com/vectordotdev/vector  --rev v0.25.2
Initialized empty Git repository in /tmp/git-checkout-tmp-OOxCoXBD/vector/.git/
remote: Enumerating objects: 7770, done.
remote: Counting objects: 100% (7770/7770), done.
remote: Compressing objects: 100% (5832/5832), done.
remote: Total 7770 (delta 558), reused 5614 (delta 448), pack-reused 0
Receiving objects: 100% (7770/7770), 16.10 MiB | 12.07 MiB/s, done.
Resolving deltas: 100% (558/558), done.
From https://github.com/vectordotdev/vector
 * tag               v0.25.2    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is d690c440ded1646e07d3c7dee73db09953f745bb
path is /nix/store/ws0h32b5q0nl4s6kn1ms67fr9ng3lysn-vector
git human-readable version is -- none --
Commit date is 2022-11-29 09:46:18 -0800
hash is 0c0bbqp6k4nirw347r54sp9mpsfyzyvb7v47rrs6wmy0nxlmaj42
{
  "url": "https://github.com/vectordotdev/vector",
  "rev": "d690c440ded1646e07d3c7dee73db09953f745bb",
  "date": "2022-11-29T09:46:18-08:00",
  "path": "/nix/store/ws0h32b5q0nl4s6kn1ms67fr9ng3lysn-vector",
  "sha256": "0c0bbqp6k4nirw347r54sp9mpsfyzyvb7v47rrs6wmy0nxlmaj42",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```
