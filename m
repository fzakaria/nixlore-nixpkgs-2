From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] ansible: v2.9.9 -> v2.9.10
Date: Mon, 22 Jun 2020 22:26:59 +0000
Message-ID: <91158.r435316002@nixpkgs.nixlore.dev>
In-Reply-To: <91158@nixpkgs.nixlore.dev>
References: <91158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91158#pullrequestreview-435316002
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/91158
1 package marked as broken and skipped:
ansible_2_6

1 package failed to build:
python27Packages.ansible-lint

15 packages built:
ansible ansible-lint ansible_2_7 ansible_2_9 kargo python27Packages.ansible python27Packages.pytest-ansible python37Packages.ansible-kernel python37Packages.ansible-runner python37Packages.pytest-ansible python38Packages.ansible python38Packages.ansible-kernel python38Packages.ansible-lint python38Packages.ansible-runner python38Packages.pytest-ansible
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
