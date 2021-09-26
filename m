From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wg-quick doesn't work with systemd-resolved
Date: Sun, 26 Sep 2021 11:56:54 +0000
Message-ID: <139526.c927293019@nixpkgs.nixlore.dev>
In-Reply-To: <139526@nixpkgs.nixlore.dev>
References: <139526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139526#issuecomment-927293019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should not hard-code `resolveconf` at all or only add `openresolve` as a fall back path after the global path?
