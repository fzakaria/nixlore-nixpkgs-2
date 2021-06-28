From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound service broken
Date: Mon, 28 Jun 2021 06:44:20 +0000
Message-ID: <128463.c869405797@nixpkgs.nixlore.dev>
In-Reply-To: <128463@nixpkgs.nixlore.dev>
References: <128463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128463#issuecomment-869405797
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks pretty standard: https://github.com/NLnetLabs/unbound/blob/13e445d50b6e2a9441d9364d4213a57781d9e6f1/daemon/daemon.c#L693 Should be visible in strace.
