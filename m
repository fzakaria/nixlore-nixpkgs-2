From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.py4j: 0.10.9 -> 0.10.9.1
Date: Thu, 15 Oct 2020 18:19:45 +0000
Message-ID: <100623.r509651615@nixpkgs.nixlore.dev>
In-Reply-To: <100623@nixpkgs.nixlore.dev>
References: <100623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100623#pullrequestreview-509651615
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

pyspark needs to be update:
```
  ERROR: Could not find a version that satisfies the requirement py4j==0.10.9 (from pyspark==3.0.0) (from versions: none)
  ERROR: No matching distribution found for py4j==0.10.9 (from pyspark==3.0.0)
```
```
https://github.com/NixOS/nixpkgs/pull/100623
3 packages marked as broken and skipped:
python27Packages.databricks-connect python37Packages.databricks-connect python38Packages.databricks-connect

3 packages failed to build:
python27Packages.pyspark python37Packages.pyspark python38Packages.pyspark

6 packages built:
python27Packages.py4j python27Packages.python-ldap-test python37Packages.py4j python37Packages.python-ldap-test python38Packages.py4j python38Packages.python-ldap-test
```
