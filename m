From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] gitlab: 13.12.4 -> 14.0.5
Date: Sat, 10 Jul 2021 21:31:39 +0000
Message-ID: <128964.c877707266@nixpkgs.nixlore.dev>
In-Reply-To: <128964@nixpkgs.nixlore.dev>
References: <128964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128964#issuecomment-877707266
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against moving GitLab to a new major release, considering the current one won't be supported till the end of our release lifecycle.

However, we probably should link better to these notes. I assume it'd be fine if we add a section to the *21.05* release notes about GitLab being upgraded to 14, requiring a PostgreSQL upgrade, and linking to that guide.

If I'd run 21.05, update the channel and see the evaluation error, I'd probably try to find some pointers in there - and bumping the GitLab minor version probably is worth a release note entry anyways.
