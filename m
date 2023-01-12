From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Thu, 12 Jan 2023 01:00:00 +0000
Message-ID: <210112.c1379674371@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379674371
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point is I don't understand why it matters what glibc could actually do, the problem today is that it does need `libgcc_s` in common situations encountered by popular programs. For example, [CPython](https://bugs.python.org/issue42888#msg385439) (though they are trying to reduce its usage as this keeps biting them).

Do you propose changing (or at least make a note that it could be changed in the future) glibc to need `libgcc_s` in fewer circumstances, i.e. those which are unlikely to be encountered in real-world code? What about for older versions?
