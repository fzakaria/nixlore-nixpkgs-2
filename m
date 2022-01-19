From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: Prebuild HOL session
Date: Wed, 19 Jan 2022 17:27:28 +0000
Message-ID: <154272.c1016697035@nixpkgs.nixlore.dev>
In-Reply-To: <154272@nixpkgs.nixlore.dev>
References: <154272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154272#issuecomment-1016697035
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you might be right, I tried forward porting that commit but also ran into a build failure.

The handling of external processes changed in this release, that's why it is not working any more.

I also removed the bash input and verified that the heaps that are built are indeed working as expected. The error can be safely ignored
