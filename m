From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS issue prevent apps to connect anymore
Date: Mon, 27 Jul 2020 16:35:21 +0000
Message-ID: <93955.c664504741@nixpkgs.nixlore.dev>
In-Reply-To: <93955@nixpkgs.nixlore.dev>
References: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-664504741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to track back the issue to the commit 2b7c0dcdaab946153b0eaba5f2420f15ea27b0d6
Before this commit it works perfectly.

EDIT: It seems that there is an update related to `nss` in this commit (see #93465) I believe that could be related to this specific change.
