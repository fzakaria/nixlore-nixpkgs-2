From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django is causing diskcache to be disabled in Python
Date: Tue, 18 Aug 2020 02:56:02 +0000
Message-ID: <95725.c675219328@nixpkgs.nixlore.dev>
In-Reply-To: <95725@nixpkgs.nixlore.dev>
References: <95725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95725#issuecomment-675219328
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to override the `diskcache` `disabled` property? It seems like I can't set `disabled` to `false` because overriding the derivation evaluates the disabledness of the derivation.
