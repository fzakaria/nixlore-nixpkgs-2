From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] terraform-providers: update 2023-06-01
Date: Thu, 01 Jun 2023 03:53:55 +0000
Message-ID: <235318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235318
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic update by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.

https://github.com/NixOS/nixpkgs/actions/runs/5139928320

These providers failed to update:
```
terraform-provider-helm.log
```

Check that all providers build with:
```
@ofborg build terraform.full
```
If there is more than ten commits in the PR `ofborg` won't build it automatically and you will need to use the above command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235318
base-commit: 12e17c2a955edec8678d61177a7b030eb42be1ca
