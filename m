From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: git-2.35.1: 6 advisories [7.5]
Date: Fri, 01 Apr 2022 20:20:35 +0000
Message-ID: <166639.c1086291052@nixpkgs.nixlore.dev>
In-Reply-To: <166639@nixpkgs.nixlore.dev>
References: <166639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166639#issuecomment-1086291052
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading https://wwws.nightwatchcybersecurity.com/2022/02/11/gitbleed/ confirms my suspicions. Let's just close this then :) This is basically already fixed/documented via the CVE now (might help as most users probably aren't aware how Git works behind the scenes - but then again any (temporarily) leaked secrets should be rotated anyway).

Edit: Out of curiosity I looked a bit around and other distros are obviously doing the same:
- https://access.redhat.com/security/cve/cve-2022-24975: "The "GitBleed" issue can't be fixed, because it requires basic user education" :D
- https://www.suse.com/de-de/security/cve/CVE-2022-24975.html
- https://security-tracker.debian.org/tracker/CVE-2022-24975
- https://ubuntu.com/security/CVE-2022-24975
