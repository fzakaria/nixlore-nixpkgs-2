From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chispa: init at 0.8.3
Date: Fri, 18 Feb 2022 23:21:06 +0000
Message-ID: <160387.c1045335905@nixpkgs.nixlore.dev>
In-Reply-To: <160387@nixpkgs.nixlore.dev>
References: <160387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160387#issuecomment-1045335905
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones This lib depends on Apache Spark being installed. Do you know a way to test it?

```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: chispa
Can't find Apache Spark. Please set environment variable SPARK_HOME to root of installation!
```
