From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backport oauth2_proxy: 6.0.0 -> 7.0.1 [security]
Date: Sun, 18 Apr 2021 20:59:03 +0000
Message-ID: <119795.c822060352@nixpkgs.nixlore.dev>
In-Reply-To: <119795@nixpkgs.nixlore.dev>
References: <119795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119795#issuecomment-822060352
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll either have to mark it as insecure or backport that particular security fix. The issue is that (to the best to my recollection) backward incompatible changes are disallowed on the release branches.

Reading the changelog suggests that 6.1.1 should be good to use:  https://github.com/oauth2-proxy/oauth2-proxy/blob/master/CHANGELOG.md#changes-since-v611
