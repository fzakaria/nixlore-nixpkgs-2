From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cattrs: 1.8.0 -> 1.10.0
Date: Sat, 05 Feb 2022 03:01:33 +0000
Message-ID: <158163.r873753693@nixpkgs.nixlore.dev>
In-Reply-To: <158163@nixpkgs.nixlore.dev>
References: <158163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158163#pullrequestreview-873753693
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/158163

3 packages marked as broken and skipped:
python310Packages.tvdb_api python39Packages.tvdb_api tvnamer

1 package failed to build:
python310Packages.statmake

16 packages built:
apache-airflow cryptop home-assistant-component-tests.bsblan mnamer python310Packages.apache-airflow python310Packages.bsblan python310Packages.cattrs python310Packages.pysychonaut python310Packages.requests-cache python310Packages.typed-settings python39Packages.bsblan python39Packages.cattrs python39Packages.pysychonaut python39Packages.requests-cache python39Packages.statmake python39Packages.typed-settings
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
