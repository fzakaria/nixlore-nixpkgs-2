From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3912
Date: Sun, 07 Mar 2021 08:11:53 +0000
Message-ID: <115277.c792236321@nixpkgs.nixlore.dev>
In-Reply-To: <115277@nixpkgs.nixlore.dev>
References: <115277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115277#issuecomment-792236321
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto: I would hope not! This is the latest version as per [mp.vs/MS-vsliveshare.vsliveshare](https://marketplace.visualstudio.com/items?itemName=MS-vsliveshare.vsliveshare).

The extension was broken due to not having been updated in nixpkgs for months, while depending on an [unstable "proposed" API](https://github.com/microsoft/vscode/issues/88309) that was [later removed](https://github.com/microsoft/vscode/commit/0f9ee98846788e967f41385fdddaedc4b1cd5b78#diff-298da9f1fcf1413ec8668791d137b170183f304bbd534403e1c04ae952f80050). Having automatic update PRs for VS Code extensions would help prevent future issues of this sort cropping up (and more closely reflect how they're used by normal people). @ryantm, is this something that would be simple to add to your bot?

> This is the place for API experiments and proposals.
> These API are NOT stable and subject to change. They are only available in the Insiders
> distribution and CANNOT be used in published extensions.

Perhaps Microsoft should read their own documentation :)
