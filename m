From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/70] terraform-providers: update 2023-10-14
Date: Sat, 14 Oct 2023 05:59:06 +0000
Message-ID: <260998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260998
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic update by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.

https://github.com/NixOS/nixpkgs/actions/runs/6515460767

These providers failed to update:
```
terraform-provider-aiven.log
terraform-provider-auth0.log
terraform-provider-aws.log
terraform-provider-azurerm.log
terraform-provider-hcloud.log
terraform-provider-vault.log
```

Check that all providers build with:
```
@ofborg build terraform.full
```
If there is more than ten commits in the PR `ofborg` won't build it automatically and you will need to use the above command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260998
base-commit: aef16f9cb42290dca27588d6229a668740a79296
