From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc10: 10.2 -> 10.3
Date: Fri, 30 Apr 2021 14:09:24 +0000
Message-ID: <119219.c830121850@nixpkgs.nixlore.dev>
In-Reply-To: <119219@nixpkgs.nixlore.dev>
References: <119219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119219#issuecomment-830121850
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up, this might have broken some builds due to some other `-Werror-format` behaviour errors:

https://github.com/NixOS/nixpkgs/pull/121264

We should probably run a hydra jobset to see what else broke…
