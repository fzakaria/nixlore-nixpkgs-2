From: "canihaxpls" <canihaxpls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-cdk: Can not initialize project
Date: Sun, 09 Jul 2023 13:58:35 +0000
Message-ID: <236151.c1627724240@nixpkgs.nixlore.dev>
In-Reply-To: <236151@nixpkgs.nixlore.dev>
References: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151#issuecomment-1627724240
X-GitHub-Login: canihaxpls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing similar issue on Nixos 23.05 and Nodejs 18.16.3

The CDK package available on nixpkgs is 2.80

Affected CDK CLI Versions on Node 18+ are
cli: >=2.80.0 <2.83.1

Fix:  Fix is to use cli version 2.87 which isn't available it seems

Or use node js 16
