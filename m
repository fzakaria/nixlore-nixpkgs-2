From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: added md-to-db reminder
Date: Sun, 07 Nov 2021 15:14:46 +0000
Message-ID: <141820.rc744273196@nixpkgs.nixlore.dev>
In-Reply-To: <141820.rc744269138@nixpkgs.nixlore.dev>
References: <141820@nixpkgs.nixlore.dev> <141820.rc744269138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141820#discussion_r744273196
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -28,4 +28,5 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
>    - [ ] (Package updates) Added a release notes entry if the change is major or breaking
>    - [ ] (Module updates) Added a release notes entry if the change is significant
>    - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
> +  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes

If I understood you correctly, then yeah — restructuring doc you've mentioned may prove useful.

Solution I propose tries to mitigate a pain point associated with adding "release notes" section.
As I see it, checklist itself is not designed to be a full documentation for how to contribute to nixpkgs -- it is only here to address critical-ish stuff people should really be reminded of checking before making PRs. 

Even if they don't check those boxes, they would at least see that there is such thing as "generating release notes if release notes were added".

And "single source of truth" as good as it sounds wouldn't be read by most of our conributors :(
