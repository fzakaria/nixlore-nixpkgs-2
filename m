From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.9.13 -> 0.9.20
Date: Thu, 08 Jun 2023 08:05:55 +0000
Message-ID: <236508.c1582098861@nixpkgs.nixlore.dev>
In-Reply-To: <236508@nixpkgs.nixlore.dev>
References: <236508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236508#issuecomment-1582098861
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm worried that I can't rebase onto `staging` safely even following [instructions](https://github.com/NixOS/nixpkgs/blob/5836559f2a4b925f6de41a92422d11626134a2e0/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging), because the `rebase --onto` command is visiting 30K commits and finding conflicts. So it is unfortunate but more expedient this time for me to close this and open a new PR.
