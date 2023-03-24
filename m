From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Pantheon: default to mutter 43
Date: Fri, 24 Mar 2023 03:40:25 +0000
Message-ID: <222752.c1482204757@nixpkgs.nixlore.dev>
In-Reply-To: <222752@nixpkgs.nixlore.dev>
References: <222752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222752#issuecomment-1482204757
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It looks like in mutter 42 the mess up only happens with glib 2.76 (or G_SLICE=always-malloc) + opening more than 2 windows of the same application (e.g. 3 vscode windows as shown in screenshot)~~

(Though I would say this observation probably won't match what is fixed in the end)
