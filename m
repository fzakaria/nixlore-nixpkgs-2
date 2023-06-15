From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: enable cleanOnBoot by default
Date: Thu, 15 Jun 2023 17:58:58 +0000
Message-ID: <237759.c1593506705@nixpkgs.nixlore.dev>
In-Reply-To: <237759@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759#issuecomment-1593506705
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soft disagree; it's a more sensible default, and users who are upgrading an existing system can be informed of the potential performance impact and opt out upon reading the release notes.

If we care that much, we could make it dependent on stateVersion so that it doesn't change for existing systems, but I think that's a bit ugly and definitely overkill.
