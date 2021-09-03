From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow to execute pluginupdate.py script in CI environment
Date: Fri, 03 Sep 2021 10:33:33 +0000
Message-ID: <136565.c912437932@nixpkgs.nixlore.dev>
In-Reply-To: <136565@nixpkgs.nixlore.dev>
References: <136565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136565#issuecomment-912437932
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs_repo ios used at https://github.com/NixOS/nixpkgs/pull/136565/files#diff-b20e564fcce1bcafb377cf0dc2061b3e11a2aa597ca82953d921822555ac9217R565 so you have to take that into account too.

`nixpkgs_repo` is only used after a `if autocommit:` 
If the variable is defined inside the first `if` block, it will be available in the other `if`s, it has a function scope
