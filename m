From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: avoid unnecessary dependency on texlinks
Date: Sun, 26 Mar 2023 00:14:42 +0000
Message-ID: <222323.c1483954168@nixpkgs.nixlore.dev>
In-Reply-To: <222323@nixpkgs.nixlore.dev>
References: <222323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222323#issuecomment-1483954168
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gather the problem is that the call to himktables, which generates hitables.c, fails? It's pretty safe to say that this PR is unrelated to that. At best, the PR changes the dependency order, but functionally speaking it's a no-op, we are running the same code as before.

I see. Then let's just get this in now and fix the cross-compilation in a separate PR.
