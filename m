From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-render-docs: use packageOverrides to construct python packages
Date: Tue, 14 Mar 2023 11:23:10 +0000
Message-ID: <218673.r1339045713@nixpkgs.nixlore.dev>
In-Reply-To: <218673@nixpkgs.nixlore.dev>
References: <218673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218673#pullrequestreview-1339045713
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

had to change a dependency name to all-lowercase to fix the build, but now everything seems to work fine.

nixpkgs-review says:
```
3 packages marked as broken and skipped:
apache-airflow python310Packages.apache-airflow python311Packages.apache-airflow

1 package blacklisted:
nixos-install-tools
```

Reviewed-by: pennae <pennae@users.noreply.github.com>
