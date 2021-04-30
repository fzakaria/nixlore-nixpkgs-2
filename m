From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coqPackages.VST:_2.6_=E2=86=92_2.7.1?=
Date: Fri, 30 Apr 2021 12:20:02 +0000
Message-ID: <121242.c830055289@nixpkgs.nixlore.dev>
In-Reply-To: <121242@nixpkgs.nixlore.dev>
References: <121242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121242#issuecomment-830055289
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Sure, we actually had discussed a related issue with @Zimmi48 recently.
For CI purposes it appeared convenient to relocate compcert in coqPackages, and reexport it at toplevel with version overrides if necessary.
Doing this would make everything more uniform and we wouldn't have to specialize the version at call-site like you did.
That's what I advocate...
