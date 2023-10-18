From: "jacobranson" <jacobranson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any version of Steam Proton past version 5.0-10 causes games to not launch.
Date: Wed, 18 Oct 2023 02:34:43 +0000
Message-ID: <207374.c1767519177@nixpkgs.nixlore.dev>
In-Reply-To: <207374@nixpkgs.nixlore.dev>
References: <207374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207374#issuecomment-1767519177
X-GitHub-Login: jacobranson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found that doing the following makes my games work under Proton again. For reference, I have tested with Hogwarts Legacy and Red Dead Redemption 2.

- In the Steam UI, search your library for "Steam Linux Runtime 2.0 (soldier)".
- Right click it, click "Properties".
- Click the "Betas" tab, and select "Previous Release" in the dropdown.

This is the same workaround as listed in this closed issue #130699. I wonder if something has regressed?
