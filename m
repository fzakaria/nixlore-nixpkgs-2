From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: add patch for CVE-2021-32613
Date: Tue, 01 Jun 2021 05:51:52 +0000
Message-ID: <125066.c851836489@nixpkgs.nixlore.dev>
In-Reply-To: <125066@nixpkgs.nixlore.dev>
References: <125066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125066#issuecomment-851836489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 how should we btw proceed with 20.09? We're one major behind there and the patches don't apply. Just skip it since it isn't critical & 20.09 is almost EOL? Or should we still try to patch it there as well? (though I'm not sure if I can get this to work properly).

Bumping the major version would be fine in theory as most radare2 users appreciate the latest version anyway. However we would still need to keep the buggy version used in radare2-cutter as newer versions of cutter uses a radare2 fork now (rizzin).
