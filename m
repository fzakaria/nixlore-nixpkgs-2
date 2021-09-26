From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Sun, 26 Sep 2021 05:44:16 +0000
Message-ID: <132633.c927237539@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-927237539
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried also with another account (this time on matrix.org) and it does not work, too.

the last few lines (directly after clicking reset under the failed message search initioalization) are 
```
[893699:0926/073440.918624:INFO:CONSOLE(2)] "Uncaught (in promise) TypeError: Cannot read property 'addInitialCheckpoints' of null", source: vector://vector/webapp/bundles/3f94521f66660fb8e8a0/vendors~init.js (2)
[893699:0926/073453.091179:INFO:CONSOLE(2)] "Starting load of AsyncWrapper for modal", source: vector://vector/webapp/bundles/3f94521f66660fb8e8a0/vendors~init.js (2)
[893699:0926/073454.503451:INFO:CONSOLE(2)] "EventIndex: Deleting event index.", source: vector://vector/webapp/bundles/3f94521f66660fb8e8a0/vendors~init.js (2)
[893699:0926/073454.515828:INFO:CONSOLE(2)] "EventIndex: Error initializing the event index [object Object]", source: vector://vector/webapp/bundles/3f94521f66660fb8e8a0/vendors~init.js (2)
[893699:0926/073454.515874:INFO:CONSOLE(2)] "Uncaught (in promise) TypeError: Cannot read property 'addInitialCheckpoints' of null", source: vector://vector/webapp/bundles/3f94521f66660fb8e8a0/vendors~init.js (2)
```
