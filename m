From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 92: terraform-0.13.0: 1 advisory [9.8]
Date: Fri, 11 Sep 2020 19:53:15 +0000
Message-ID: <96829.c691283918@nixpkgs.nixlore.dev>
In-Reply-To: <96829@nixpkgs.nixlore.dev>
References: <96829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96829#issuecomment-691283918
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus The aws provider is package by nixpkgs: https://github.com/NixOS/nixpkgs/blob/241eef1ec360ea3a578d996cee71051ee563c3c6/pkgs/applications/networking/cluster/terraform-providers/data.nix#L75-L82

This issue should still be closed since according to NVD report it looks like its referencing a pretty old version of the aws provider:
> aws/resource_aws_iam_user_login_profile.go in the HashiCorp Terraform Amazon Web Services (AWS) provider through v1.12.0
