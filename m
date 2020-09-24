From: "arnarg" <arnarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform 0.13 providers update strategy
Date: Thu, 24 Sep 2020 20:19:45 +0000
Message-ID: <98652.c698567685@nixpkgs.nixlore.dev>
In-Reply-To: <98652@nixpkgs.nixlore.dev>
References: <98652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98652#issuecomment-698567685
X-GitHub-Login: arnarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. Since there is now an official provider registry. We can rewrite the update script to use that as a data source instead of GitHub. This would also give us with the provider source address.

Be aware that not all currently packaged providers are present in the registry, see terraform-providers.libvirt.

https://github.com/dmacvicar/terraform-provider-libvirt/issues/747
