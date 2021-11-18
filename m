From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hbase: add settings option for hbase-site.xml
Date: Thu, 18 Nov 2021 03:20:12 +0000
Message-ID: <146343.r809432576@nixpkgs.nixlore.dev>
In-Reply-To: <146343@nixpkgs.nixlore.dev>
References: <146343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146343#pullrequestreview-809432576
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks great! I'll merge now if you're happy with this... but I do wonder if there is value is specifying a stricter type, like `attrsOf (oneOf [ str int bool ])`.

Let me know. Thanks!

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
