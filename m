From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfswitch: 0.12.1119 -> 0.12.1168
Date: Wed, 25 Aug 2021 03:48:24 +0000
Message-ID: <135326.r737868841@nixpkgs.nixlore.dev>
In-Reply-To: <135326@nixpkgs.nixlore.dev>
References: <135326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135326#pullrequestreview-737868841
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built it locally with the changes and it works fine for me:

```
❯ tfswitch --bin=/home/sibi/bin/terraform
Reading required version from terraform file
Reading required version from constraint: 1.0.3
Matched version: 1.0.3
Creating directory for terraform binary at: /home/sibi/.terraform.versions
Downloading to: /home/sibi/.terraform.versions
32406882 bytes downloaded
Switched terraform to version "1.0.3"

❯ terraform --version
Terraform v1.0.3
on linux_amd64
+ provider registry.terraform.io/hashicorp/azurerm v2.68.0
+ provider registry.terraform.io/hashicorp/random v3.1.0

Your version of Terraform is out of date! The latest version
is 1.0.5. You can update by downloading from https://www.terraform.io/downloads.html
```

Reviewed-by: psibi <psibi@users.noreply.github.com>
