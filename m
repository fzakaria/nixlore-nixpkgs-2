From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] terraform-providers: update 2023-05-25
Date: Thu, 25 May 2023 03:14:00 +0000
Message-ID: <233913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233913
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic update by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.

https://github.com/NixOS/nixpkgs/actions/runs/5075633737

These providers failed to update:
```
terraform-provider-heroku.log
```

Check that all providers build with:
```
@ofborg build terraform.full
```
If there is more than ten commits in the PR `ofborg` won't build it automatically and you will need to use the above command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233913
base-commit: cd10fc488b7e96464588b4fba0eca50dc0361229
