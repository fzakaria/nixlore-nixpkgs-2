From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elementary web does not render websites
Date: Thu, 30 Dec 2021 01:07:02 +0000
Message-ID: <152612.c1002831497@nixpkgs.nixlore.dev>
In-Reply-To: <152612@nixpkgs.nixlore.dev>
References: <152612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152612#issuecomment-1002831497
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this works for me.
`webkit://gpu` and ~~random~~ webpage:

| ![2021-12-30 10-38-40 的屏幕截图](https://user-images.githubusercontent.com/20080233/147717251-a65205b0-8190-430a-a6e5-00fc6c364ccf.png) | ![2021-12-30 10-38-39 的屏幕截图](https://user-images.githubusercontent.com/20080233/147717256-8e843075-66ab-4445-9a3b-583ea863170f.png) |
|:---:|:---:|

But I think this is probably related to webkit and this is a duplicate of https://github.com/NixOS/nixpkgs/issues/32580, and a possible workaround is [this](https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-422974094).
