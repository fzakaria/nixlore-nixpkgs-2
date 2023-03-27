From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add mod_pubsub
Date: Mon, 27 Mar 2023 04:49:56 +0000
Message-ID: <222916.c1484484147@nixpkgs.nixlore.dev>
In-Reply-To: <222916@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916#issuecomment-1484484147
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All of the description fields should end with a period.

Sure, but currently most don&apos;t in the module. I was trying to copy the style (it also doesn&apos;t make a lot of sense since the aren't complete sentences). Nevertheless, completed.

> if I were to finish up and publish my dramatic rewrite of this module would you be willing to test it?

Yes, @aanderse. I would note some things if you did:

* Docs suggest [`mod_http_file_share`](https://prosody.im/doc/modules/mod_http_file_share) over `mod_http_upload` post v0.12&apos;s release. I was thinking of writing this today, but if you had a big refactor, that&apos;s okay too. `xmppComplianceSuite` would need to be updated to support both.
* `xmppComplianceSuite` is great, but I also wanted to add `movimCompliance = true` according to [Movim&apos;s Prosody docs](https://github.com/movim/movim/wiki/Configure%20prosody) (require `mod_pubsub` (here), assert max items in pubsub and pep, add author).

I would also be available for pairing or other feedback if it would move things along more smoothly.
