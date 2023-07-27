From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tools: rework argv0 parsing
Date: Thu, 27 Jul 2023 13:18:05 +0000
Message-ID: <245675.c1653613528@nixpkgs.nixlore.dev>
In-Reply-To: <245675@nixpkgs.nixlore.dev>
References: <245675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245675#issuecomment-1653613528
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a ton of complexity. Have you tried submitting a patch upstream for "tpm2 --version" to work when argv0 is an absolute path? The fact that this doesn't work sounds like a clear bug to me, and if it's fixed I think we could just use --inherit-argv0?
