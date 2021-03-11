From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Thu, 11 Mar 2021 14:56:49 +0000
Message-ID: <99198.c796796473@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-796796473
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note if you see an error like:

```
$ terraform init

Initializing the backend...

Initializing provider plugins...
- Finding latest version of hashicorp/aws...

Error: Failed to query available provider packages

Could not retrieve the list of available versions for provider hashicorp/aws:
provider registry.terraform.io/hashicorp/aws was not found in any of the
search locations

- /nix/store/fam6azhh0wlpaxa27rbxkjyqzrla50xn-tf-plugin-env/bin
```

it might be because you're on 20.09 and 20.09 doesn't have this PR applied.
