From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: Update alicloud to v1.133.0
Date: Wed, 24 Nov 2021 05:24:46 +0000
Message-ID: <136149.c977544487@nixpkgs.nixlore.dev>
In-Reply-To: <136149@nixpkgs.nixlore.dev>
References: <136149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136149#issuecomment-977544487
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like d1dfdf7b3b860ea0beec5271c47c1276f0790c17, the `alicloud` provider move from

https://github.com/terraform-providers/terraform-provider-alicloud

to

https://github.com/aliyun/terraform-provider-alicloud

And the current version is 1.144.0, not 1.86.0.

The original one from terraform-providers does not update anymore, pull request https://github.com/NixOS/nixpkgs/pull/146889 does not address this.
