From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.0.5 -> 14.1.0
Date: Sat, 24 Jul 2021 17:11:52 +0000
Message-ID: <131017.c886081881@nixpkgs.nixlore.dev>
In-Reply-To: <131017@nixpkgs.nixlore.dev>
References: <131017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131017#issuecomment-886081881
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure - but I'm asking what qualifies this bump for the stable branch?

GitLab updates are usually backported, because security patches and bugfixes are not backported for more than 3 months. If we don't backport this now, we will need to do a huge version jump in three months in order to deliver security updates and bugfixes.
