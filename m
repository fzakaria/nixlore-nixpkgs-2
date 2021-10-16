From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: added md-to-db reminder
Date: Sat, 16 Oct 2021 11:07:40 +0000
Message-ID: <141820.rc730248390@nixpkgs.nixlore.dev>
In-Reply-To: <141820.patch.de211a38e2b9@nixpkgs.nixlore.dev>
References: <141820@nixpkgs.nixlore.dev> <141820.patch.de211a38e2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141820#discussion_r730248390
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -28,4 +28,5 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
>    - [ ] (Package updates) Added a release notes entry if the change is major or breaking
>    - [ ] (Module updates) Added a release notes entry if the change is significant
>    - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
> +  - [ ] (Any change) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes

```suggestion
  - [ ] (Documentation update) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
```
