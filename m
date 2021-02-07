From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 3.3.1 -> 3.3.2 (security, CVE-2020-36242)
Date: Sun, 07 Feb 2021 19:07:34 +0000
Message-ID: <112321.c774737283@nixpkgs.nixlore.dev>
In-Reply-To: <112321@nixpkgs.nixlore.dev>
References: <112321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112321#issuecomment-774737283
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 3.3.2 adds only one new commit with the small fix btw:
https://github.com/pyca/cryptography/commit/82b6ce28389f0a317bc55ba2091a74b346db7cae#diff-b81ebda89021aab11aceb5d95cf253b81f9dcdf630468c0483af411cc5005662

So I guess we could merge this into `staging-next` to still get it into #112095 (cc @mweinelt).
**Edit:** I rebased and force-pushed so that this PR can also be merged into `staging-next` (feel free to change the base/target branch via the GitHub UI).
