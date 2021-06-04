From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: wrap binaries in all outputs
Date: Fri, 04 Jun 2021 00:45:06 +0000
Message-ID: <92710.c854275370@nixpkgs.nixlore.dev>
In-Reply-To: <92710@nixpkgs.nixlore.dev>
References: <92710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92710#issuecomment-854275370
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `qdbusviewer` is still broken today.
> 
> > `assistant, designer, linguist, pixeltool, qcollectiongenerator, qhelpgenerator` are broken as well.
> 
> `qdbusviewer` and everything in the quoted list work for me now. Did something change in the interim?

Doesn't work for me:
```
$ result-bin/bin/qdbusviewer 
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

fish: Job 1, 'result-bin/bin/qdbusviewer' terminated by signal SIGABRT (Abort)
```
