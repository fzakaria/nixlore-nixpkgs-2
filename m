From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom (text editor) crashes when attempting to use the open-file dialogue
Date: Tue, 21 Jul 2020 22:28:49 +0000
Message-ID: <93605.c662139353@nixpkgs.nixlore.dev>
In-Reply-To: <93605@nixpkgs.nixlore.dev>
References: <93605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93605#issuecomment-662139353
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a crash with the same error message was fixed in 57d5e2b20d97775be5c3853b0a04096a36ac224c, but I can still reproduce this. I originally thought it could be related to #90645, but `strictDeps` isn't enabled by default in stdenv.
