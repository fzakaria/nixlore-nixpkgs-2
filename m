From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Wed, 01 Nov 2023 07:16:18 +0000
Message-ID: <249387.c1788519140@nixpkgs.nixlore.dev>
In-Reply-To: <249387@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#issuecomment-1788519140
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the heads up.
> 
> I think it's already packaged as [`tfplugindocs`](https://github.com/NixOS/nixpkgs/blob/6895e18ae034c15e5912a88936b80000bc3c154a/pkgs/development/tools/tfplugindocs/default.nix). Would you mind moving your changes to that expression?
> 
> Also, IMHO `terraform-plugin-docs` is a more adequate name, since it's discoverable and it's used by [AUR](https://repology.org/project/terraform-plugin-docs/versions). What do you think of renaming `tfplugindocs` to `terraform-plugin-docs`?

@marsam Thank you for your help!
Oops, I didn't realise there was already a package for terraform-plugin-docs 😅
I created another PR to rename the package: https://github.com/NixOS/nixpkgs/pull/264756
