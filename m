From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build, blocks 20.09 and unstable
Date: Tue, 24 Nov 2020 08:46:40 +0000
Message-ID: <103070.c732748085@nixpkgs.nixlore.dev>
In-Reply-To: <103070@nixpkgs.nixlore.dev>
References: <103070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103070#issuecomment-732748085
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is still valid. I often have to restart the firefox jobs on hydra. I wonder if it might just be that new single-core linking phase (of rust code?) that I've seen when doing local builds. I've been wondering if firefox should get the `big-parallel` feature so we get a builder that is less packed with other jobs at the same time.
