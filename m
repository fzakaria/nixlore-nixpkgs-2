From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Sat, 21 Aug 2021 13:48:32 +0000
Message-ID: <125992.c903118979@nixpkgs.nixlore.dev>
In-Reply-To: <125992@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#issuecomment-903118979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I can only see a single remaining regression that seems related:
https://hydra.nixos.org/build/150434307/nixlog/7

EDIT: my method wouldn't notice tests that were failing already for some other reason, but that seems OK.
