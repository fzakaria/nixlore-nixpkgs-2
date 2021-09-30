From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CodeHawk static analysis tool suite
Date: Thu, 30 Sep 2021 15:01:32 +0000
Message-ID: <140047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140047
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> The CodeHawk Tool Suite, originally developed by Kestrel Technology, is a sound static analysis platform based on the mathematical theory of abstract interpretation developed by Patrick and Radhia Cousot. CodeHawk consists of a programming-language independent abstract interpretation engine and three language front ends [Java, C, x86]

Nixpkgs could use it to check its own C programs, such as the setuid wrappers and #124556.

For packaging it seems we'll need at least these repos:

https://github.com/static-analysis-engineering/codehawk
https://github.com/static-analysis-engineering/CodeHawk-C

This is _not_ about the JavaScript codehawk project, which seems to be entirely unrelated, despite performing performing some kind of analysis on JS.


**Metadata**

* homepage URL: http://kestreltechnology.com/technology.html
* source URL: https://github.com/static-analysis-engineering/codehawk
* license: mit
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140047
