From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.packdir: better merge of plugins
Date: Sat, 01 Oct 2022 06:50:33 +0000
Message-ID: <193323.c1264266440@nixpkgs.nixlore.dev>
In-Reply-To: <193323@nixpkgs.nixlore.dev>
References: <193323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193323#issuecomment-1264266440
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This line](https://github.com/NixOS/nixpkgs/pull/193323/files#diff-306c5ba447fdd670c2073cff6492cc1436be881291d77ff9041eb49399a46767R170) breaks using `buildVimPlugin` without a `pname` (i.e. specifying `name` instead of `pname` and `version`).

I noticed since this broke a local plugin definition. Is the change necessary/intended?
