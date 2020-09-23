From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_why3:_1.3.1_=E2=86=92_1.3.3?=
Date: Wed, 23 Sep 2020 01:34:31 +0000
Message-ID: <98441.c697069630@nixpkgs.nixlore.dev>
In-Reply-To: <98441@nixpkgs.nixlore.dev>
References: <98441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98441#issuecomment-697069630
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By design of UTF-8, grep is compatible with “unicode” texts and patterns. For instance you can write the following shell command and get interesting results:

~~~
git log | grep 'why3:.*\(→\|->\)'
~~~

I’ve just amended the commit message.
