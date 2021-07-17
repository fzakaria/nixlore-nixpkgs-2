From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Sat, 17 Jul 2021 20:02:35 +0000
Message-ID: <130469.c881952857@nixpkgs.nixlore.dev>
In-Reply-To: <130469@nixpkgs.nixlore.dev>
References: <130469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130469#issuecomment-881952857
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Seems like this now only causes 2 rebuilds, probably due to the url from maude changing from http to https.

Result of `nixpkgs-review pr 130469` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- maude
- wishbone-tool
