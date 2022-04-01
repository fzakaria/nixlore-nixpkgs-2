From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: git-2.35.1: 6 advisories [7.5]
Date: Fri, 01 Apr 2022 20:15:00 +0000
Message-ID: <166639.c1086286852@nixpkgs.nixlore.dev>
In-Reply-To: <166639@nixpkgs.nixlore.dev>
References: <166639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166639#issuecomment-1086286852
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly false positives. All CVEs are for Jenkins' Git plugin - except CVE-2022-24975.

CVE-2022-24975 seems relevant but there's no new version available yet and it seems to be just about the documentation:
> The --mirror documentation for Git through 2.35.1 does not mention the availability of deleted content, aka the "GitBleed" issue.

Sounds irrelevant to me as this is apparently only about documentation and shouldn't be surprising/new (at least not for any "advanced" Git user).
That would also explain why no fix was released since the publication which was already a while ago (`2022-02-11: Initial publication`).
