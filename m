From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batik: 1.14 -> 1.15
Date: Sat, 24 Sep 2022 07:06:28 +0000
Message-ID: <192697.r1119186402@nixpkgs.nixlore.dev>
In-Reply-To: <192697@nixpkgs.nixlore.dev>
References: <192697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192697#pullrequestreview-1119186402
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything seems fine in the outputs.

Changelog extracted from https://svn.apache.org/repos/asf/xmlgraphics/batik/trunk/CHANGES
```
1.14 -> 1.15
------------

BATIK-1260: Java 11 module error
BATIK-1321: Remove Xerces
BATIK-1299: Batik-all jar has all classes so should not pull other jars also
BATIK-1329: Remove xalan
BATIK-1331: Jar url should be blocked by DefaultExternalResourceSecurity
BATIK-1333: Block external resource before calling fop
BATIK-1335: Jar url should be blocked by DefaultScriptSecurity
```
Includes fixes for CVE-2022-38398, CVE-2022-38648 and CVE-2022-40146.

Result of `nixpkgs-review pr 192697` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- batik

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
