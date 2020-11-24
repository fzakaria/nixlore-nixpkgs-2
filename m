From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09, staging] glibc: fix CVE-2020-6096
Date: Tue, 24 Nov 2020 16:16:38 +0000
Message-ID: <104685.c733082354@nixpkgs.nixlore.dev>
In-Reply-To: <104685@nixpkgs.nixlore.dev>
References: <104685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104685#issuecomment-733082354
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat  - after discussions on #nixos-security we decided to pull the minimal changeset to address the security vulnerability.

There's so much domain knowledge required to make a judgement call as to which patches are fixes and which are 'fixes that will break things' that we took the safest path.

The provided patches only patch the arm arch specific files - the safest option.  As you said, other potential patches are better left for later in the hands of someone better equipped to deal with that domain.
