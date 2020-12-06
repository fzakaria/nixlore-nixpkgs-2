From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyper has missing libraries
Date: Sun, 06 Dec 2020 19:17:32 +0000
Message-ID: <105961.c739549336@nixpkgs.nixlore.dev>
In-Reply-To: <105961@nixpkgs.nixlore.dev>
References: <105961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105961#issuecomment-739549336
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh, my mistake, I read this too quick, I just tried to run it and thought you couldn't run it because of those missing libraries. But seems like it can run without them. So yes I can reproduce it.

This should be fixed with an autoPatchelfHook.
