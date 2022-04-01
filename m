From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_firefox:_spring_cleaning_=F0=9F=A6=8A?=
Date: Fri, 01 Apr 2022 03:44:56 +0000
Message-ID: <165161.c1085385222@nixpkgs.nixlore.dev>
In-Reply-To: <165161@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161#issuecomment-1085385222
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-mozilla is an overlay. It doesn’t choose what version of Nixpkgs to consume. Nor should it, even if it could be written to do so: the Firefox closure includes nearly 1 GB of libraries that should remain up-to-date for security and should preferably be shared with the current system for space and download efficiency. Clearly the current architecture isn’t perfect but it’s not without justification.

Besides, Firefox updates are generally backported to stable pretty quickly (as they should be).

I don’t doubt that these changes were made for a reason and I don’t have a specific proposal for making this better—but if there is something to be improved, we shouldn’t hide behind “this is _unstable_” to avoid thinking about it.
