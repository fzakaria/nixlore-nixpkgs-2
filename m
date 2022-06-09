From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.31.0 -> 0.31.1
Date: Thu, 09 Jun 2022 05:27:24 +0000
Message-ID: <176987.r1000737002@nixpkgs.nixlore.dev>
In-Reply-To: <176987@nixpkgs.nixlore.dev>
References: <176987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176987#pullrequestreview-1000737002
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff and ofborg LGTM.

Probably will need to backport it too since it comes with a few fixes, notably:

- Fix libgit2 SSH host key verification (source-controller & image-automation-controller)
- Fix service account impersonation when using target namespace (helm-controller)

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
