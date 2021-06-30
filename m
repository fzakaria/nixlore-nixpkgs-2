From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: add missing dependency to websocket-client
Date: Wed, 30 Jun 2021 00:53:06 +0000
Message-ID: <128476.c871017280@nixpkgs.nixlore.dev>
In-Reply-To: <128476@nixpkgs.nixlore.dev>
References: <128476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128476#issuecomment-871017280
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danielfullmer please take a look at the build failure

@SuperSandro2000 the build failure was already present in master, and would require another fix.  As mentioned previously:

> (Note, octoprint on nixpkgs master appears to have been broken because of an upgrade of flask. That is a separate problem from this: https://hydra.nixos.org/build/146420109 However, nixpkgs-review on this PR would not succeed for that reason.)
