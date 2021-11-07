From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: added md-to-db reminder
Date: Sun, 07 Nov 2021 13:36:38 +0000
Message-ID: <141820.c962611931@nixpkgs.nixlore.dev>
In-Reply-To: <141820@nixpkgs.nixlore.dev>
References: <141820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141820#issuecomment-962611931
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I think we should link to the full docs https://nixos.org/manual/nixpkgs/unstable/#chap-contributing to not duplicate instructions and keep a single source of truth.

I think that it's not sufficent: that doc is not structured as a cheklist, but PR needs one.

> In my opinion commiters just need to watch out if both files change and we should probably regenerate the docs in the CI that already builds the docs and make that fail if there is a diff but don't make it blocking.

[This is already in place](https://github.com/NixOS/nixpkgs/blob/de211a38e2b95f364f50e113ca42a73f9a90c412/.github/workflows/nixos-manual.yml), but many commiters just tend to skip checks and merge right away.

Also, we can try implementing checklist checker, which would be a small CI task comparing touched nixpkgs areas with checkboxes ticked in PR -- but it even sounds obnoxious)
