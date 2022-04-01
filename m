From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_firefox:_spring_cleaning_=F0=9F=A6=8A?=
Date: Fri, 01 Apr 2022 11:23:05 +0000
Message-ID: <165161.c1085780360@nixpkgs.nixlore.dev>
In-Reply-To: <165161@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161#issuecomment-1085780360
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well in that case it's up to the users of the overlay to not expect an overlay to be stable when combined with an *unstable* channel.

Updates will continue be backported but things like this cleaning won't.

We should be mindful of others when making changes but not to the point where we should "worry" about making breaking changes.  
This is explicitly *unstable*; breaking changes are expected and encouraged.
