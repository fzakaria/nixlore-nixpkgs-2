From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound service broken
Date: Mon, 28 Jun 2021 06:25:44 +0000
Message-ID: <128463.c869396586@nixpkgs.nixlore.dev>
In-Reply-To: <128463@nixpkgs.nixlore.dev>
References: <128463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128463#issuecomment-869396586
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Type=notify` is correct. Upstream uses the same: https://github.com/NLnetLabs/unbound/blob/04e9adc6109a62f527974c7d95310e713db5adac/contrib/unbound.service.in#L56
