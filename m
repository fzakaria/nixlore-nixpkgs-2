From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 13:36:12 +0000
Message-ID: <99465.c704940644@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704940644
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  This is very uncooperative, not to mention the fact that it seems as if qutebrowser is the only python package that really needs qt514 and can't use qt515? Are we overriding the entire pythonInterpreters and breaking other packagers only to spare an override from 1 package?

I do not know what version is best used for the set, or why 5.14 was chosen at the time. Investigating now, It seems it was done ~because of feedback here https://github.com/NixOS/nixpkgs/pull/97586#discussion_r487842915.~ https://github.com/NixOS/nixpkgs/pull/97586/files#diff-2afbba83e1b14f9e0c304c769831a0e2L17
