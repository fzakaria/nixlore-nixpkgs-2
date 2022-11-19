From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trival-builders: add pre and post build hooks to runCommandWith
Date: Sat, 19 Nov 2022 17:26:00 +0000
Message-ID: <201844.r1187098397@nixpkgs.nixlore.dev>
In-Reply-To: <201844@nixpkgs.nixlore.dev>
References: <201844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201844#pullrequestreview-1187098397
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a great change and is more consistent with how we handle phases elsewhere. The principle of least surprise seems well satisfied for newcomers.

I can imagine there would be some breakage for those who already use `runHook` manually (double invocation), but its a simple enough fix.

cc @lovesegfault, @roberth, @Mic92, @jonringer, @SuperSandro2000 
Sorry for noisy ping, but I'm not sure who owns this file so chose some recent contributors.

Reviewed-by: nrdxp <nrdxp@users.noreply.github.com>
