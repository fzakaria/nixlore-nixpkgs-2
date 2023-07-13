From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] terraform-providers: update 2023-07-13
Date: Thu, 13 Jul 2023 03:33:01 +0000
Message-ID: <243195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243195
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic update by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.

https://github.com/NixOS/nixpkgs/actions/runs/5538671671

These providers failed to update:
```
terraform-provider-kubernetes.log
```

Check that all providers build with:
```
@ofborg build terraform.full
```
If there is more than ten commits in the PR `ofborg` won't build it automatically and you will need to use the above command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243195
base-commit: e481f1267246467c66bf8899bd0b77ad9ba92cc0
