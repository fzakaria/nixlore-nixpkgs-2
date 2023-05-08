From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CR50 TPM found on chromebooks
Date: Mon, 08 May 2023 13:18:38 +0000
Message-ID: <227912.r1416785894@nixpkgs.nixlore.dev>
In-Reply-To: <227912@nixpkgs.nixlore.dev>
References: <227912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227912#pullrequestreview-1416785894
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To get this merged, there are two choices:

- Wait for the next round of stable kernel updates, and ask on that PR to have this one merged at the same time so we can group the rebuilds together.
- Change the base branch to staging, where we can merge straight away, but then you'll have to wait a staging cycle before it's available.

Up to you — depends on whether you feel like watching the PR list to pounce on a stable kernels PR.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
