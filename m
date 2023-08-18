From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Fri, 18 Aug 2023 05:06:33 +0000
Message-ID: <199599.c1683359053@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1683359053
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was under impression that here either there would be an update to make wrappers readable and just read the path from the end, which would be better

FWIW I personally disagree that this would be better. It trades off "needing a C compiler" for "extra complexity in a security critical component". And especially when it appears there's no clear maintenance/ownership story for said component, I think making it as simple as possible to grasp and audit is the right direction.

> personally current version is a negative (well if someone merges it so be it but it won't be me merging)

I'd interpreted your previous comments on this PR as a "I veto merging this in its current state", so I think this clarification helps a lot!
