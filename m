From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Fri, 09 Oct 2020 03:55:05 +0000
Message-ID: <94011.c705952300@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-705952300
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there's three action items:
- [x] Add mention about `boot.kernel.sysctl."kernel.hostname"` being a work-around if a FQDN is needed. https://github.com/NixOS/nixpkgs/pull/100151 https://github.com/NixOS/nixpkgs/pull/100166
- [x] Add mention to release notes https://github.com/NixOS/nixpkgs/pull/100151 https://github.com/NixOS/nixpkgs/pull/100166
- [x] Add a read only option to get FQDN https://github.com/NixOS/nixpkgs/pull/100155

If this seems acceptable, then I think we can remove this as a blocker
