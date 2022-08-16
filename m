From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 1.10.0 -> 1.10.1
Date: Tue, 16 Aug 2022 17:18:37 +0000
Message-ID: <185189.c1216927215@nixpkgs.nixlore.dev>
In-Reply-To: <185189@nixpkgs.nixlore.dev>
References: <185189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185189#issuecomment-1216927215
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse 

it looks like 1.8.0 has that subcommand https://github.com/sigstore/cosign/blob/v1.8.0/cmd/cosign/cli/verify.go#L127

it was added in this commit https://github.com/sigstore/cosign/commit/364cadc9e41fc8e2bfc0c124b78676588db610a4 which is in tags as early as:
[v1.0.1](https://github.com/sigstore/cosign/releases/tag/v1.0.1) [v1.0.0](https://github.com/sigstore/cosign/releases/tag/v1.0.0) [cosigned-v0.0.3-dev](https://github.com/sigstore/cosign/releases/tag/cosigned-v0.0.3-dev) [cosigned-v0.0.2-dev](https://github.com/sigstore/cosign/releases/tag/cosigned-v0.0.2-dev) [cosigned-v0.0.1-dev](https://github.com/sigstore/cosign/releases/tag/cosigned-v0.0.1-dev)
which looks like all releases.

This is also backed up by the CVE listing it covering all versions excluding 1.10.1 and up
