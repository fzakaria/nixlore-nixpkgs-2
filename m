From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elinks: 0.13.5 -> 0.14.0
Date: Mon, 18 Jan 2021 16:46:08 +0000
Message-ID: <109786.c762363059@nixpkgs.nixlore.dev>
In-Reply-To: <109786@nixpkgs.nixlore.dev>
References: <109786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109786#issuecomment-762363059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ELinks 0.14.0
--------------------

Released on 2020-12-27

No changes since 0.14.0rc2.


ELinks 0.14.0rc2
--------------------

Released on 2020-12-13

* ~/.elinks/allow.txt - list of allowed url prefixes for js

ELinks 0.14.0rc1
--------------------

Released on 2020-12-06

* dblatex for pdf. PR #64
* fixes CTRL-Z. #65
* changes in mime handlers. PR #66
* fixes in data protocol. #67, #68, #71, #72, #73
* allow to wrap text in PRE. #69
* pass #fragment to external command. #75
* introduced "document.browse.search.reset". #76
* added meson as alternative build system
* in #77 I'm going to attach static binaries for released versions
* mozjs dependency updated to 52.*

Note that, to compile with javascript support you must compile by g++ with -fpermissive option.
There is a lot of warnings. Unfortunately JS often crashes. Without help from someone familiar
with SpiderMonkey, we won't go far.

As you might notice, I renamed repo to elinks.

Thanks to all involved in this release.

```
