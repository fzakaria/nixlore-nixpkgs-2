From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{jitsi-meet,prosody}: Reload prosody after switch
Date: Mon, 30 May 2022 14:19:09 +0000
Message-ID: <167013.r989420687@nixpkgs.nixlore.dev>
In-Reply-To: <167013@nixpkgs.nixlore.dev>
References: <167013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167013#pullrequestreview-989420687
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux.

We have been using this suggestion for a while on our infra and it seems to have resolved the issue. Thanks a lot! :)

EDIT: Oh, I missed the `reloadTriggers` suggestion. I will test this suggestion by tomorrow, I think.
EDIT 2: Yep, the reloadTriggers solution works as well.

Reviewed-by: yayayayaka <yayayayaka@users.noreply.github.com>
