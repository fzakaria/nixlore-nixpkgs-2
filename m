From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.cx_oracle: 8.0.1 -> 8.1.0
Date: Thu, 21 Jan 2021 08:57:44 +0000
Message-ID: <106874.c764484931@nixpkgs.nixlore.dev>
In-Reply-To: <106874@nixpkgs.nixlore.dev>
References: <106874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106874#issuecomment-764484931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog
```
Version 8.1 (December 2020)
Updated embedded ODPI-C to version 4.1.0.
Added support for new JSON data type available in Oracle Client and Database 21 and higher.
Dropped support for Python 3.5. Added support for Python 3.9.
Added internal methods for getting/setting OCI attributes that are otherwise not supported by cx_Oracle. These methods should only be used as directed by Oracle.
Minor code improvement supplied by Alex Henrie (PR 472).
Builds are now done with setuptools and most metadata has moved from setup.py to setup.cfg in order to take advantage of Python packaging improvements.
The ability to pickle/unpickle Database and API types has been restored.
Tests can now be run with tox in order to automate testing of the different environments that are supported.
The value of prefetchrows for REF CURSOR variables is now honored.
Improved documentation, samples and test suite.
```
