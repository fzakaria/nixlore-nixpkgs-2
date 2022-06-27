From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cachelib: 0.8.0 -> 0.9.0
Date: Mon, 27 Jun 2022 22:08:47 +0000
Message-ID: <179280.r1020838984@nixpkgs.nixlore.dev>
In-Reply-To: <179280@nixpkgs.nixlore.dev>
References: <179280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179280#pullrequestreview-1020838984
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/179280

3 packages marked as broken and skipped:
apache-airflow python310Packages.apache-airflow python39Packages.apache-airflow

5 packages failed to build:
powerdns-admin python310Packages.graphite_api python310Packages.influxgraph python39Packages.graphite_api python39Packages.influxgraph

12 packages built:
isso octoprint python310Packages.cachelib python310Packages.flask-caching python310Packages.flask-common python310Packages.flask-session python310Packages.howdoi python39Packages.cachelib python39Packages.flask-caching python39Packages.flask-common python39Packages.flask-session python39Packages.howdoi
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
