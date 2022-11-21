From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-discord: 3.1.0 -> 3.1.1
Date: Mon, 21 Nov 2022 13:45:19 +0000
Message-ID: <201512.c1322089158@nixpkgs.nixlore.dev>
In-Reply-To: <201512@nixpkgs.nixlore.dev>
References: <201512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201512#issuecomment-1322089158
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't want to hold up the PR for this, but is there a reason you have it marked as only supporting Linux? Looks like that may be a bit too restrictive, since it's just a Node application. (If there's no Linux-specific code, which I'm 99.9% sure about, I think this would be better set to `nodejs.meta.platforms`.)
