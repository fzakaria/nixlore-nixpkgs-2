From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: added md-to-db reminder
Date: Sun, 07 Nov 2021 14:44:51 +0000
Message-ID: <141820.rc744269138@nixpkgs.nixlore.dev>
In-Reply-To: <141820.patch.de211a38e2b9@nixpkgs.nixlore.dev>
References: <141820@nixpkgs.nixlore.dev> <141820.patch.de211a38e2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141820#discussion_r744269138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -28,4 +28,5 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
>    - [ ] (Package updates) Added a release notes entry if the change is major or breaking
>    - [ ] (Module updates) Added a release notes entry if the change is significant
>    - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
> +  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes

> I think that it's not sufficient: that doc is not structured as a checklist, but PR needs one.

Also this is duplicated with the point one level up. Why not convert that into a checklist instead of duplicating the info that is linked there?
