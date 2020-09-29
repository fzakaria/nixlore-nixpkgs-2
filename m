From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 0.11.0 -> 0.12.0
Date: Tue, 29 Sep 2020 09:44:15 +0000
Message-ID: <99083.c700592354@nixpkgs.nixlore.dev>
In-Reply-To: <99083@nixpkgs.nixlore.dev>
References: <99083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99083#issuecomment-700592354
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build can not find `tenacity>=6.2.0` but version 6.2.0 is in nixpkgs. 

```
ERROR: Could not find a version that satisfies the requirement tenacity>=6.2.0 (from databricks-cli==0.12.0) (from versions: none)
ERROR: No matching distribution found for tenacity>=6.2.0 (from databricks-cli==0.12.0)
```
