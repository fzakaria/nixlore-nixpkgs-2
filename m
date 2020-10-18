From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] singularity: 3.6.1 -> 3.6.4
Date: Sun, 18 Oct 2020 22:10:18 +0000
Message-ID: <100895.c711430892@nixpkgs.nixlore.dev>
In-Reply-To: <100895@nixpkgs.nixlore.dev>
References: <100895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100895#issuecomment-711430892
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the commit messages do not have any indication of CVEs addressed, and I'm not familar enough with the codebase to know which set of commits would be needed to resolve the CVEs. It's not possible to go to 3.6.3 either since 3.6.3 has a different severe CVE associated with it, so 3.6.4 is the closest "clean" release. It is fortunately just a bump in minor versions and should be completely backwards compatible with 3.6.1 and users shouldn't notice a difference.
