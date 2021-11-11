From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 11 Nov 2021 22:36:51 +0000
Message-ID: <131891.c966674573@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-966674573
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this heuristic based approach, but:
1. We should make it explicit, like `fixDarwinDylibNames`.
2. Do we need to block the merging of this PR? There is plenty in here that is still relevant, such as the icon conversion code, and even the application bundle creation code would probably be called as is from the hook we're describing, can we review and merge this PR first and create the hook in a follow up?
