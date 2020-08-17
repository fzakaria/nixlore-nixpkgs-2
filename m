From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 17 Aug 2020 22:14:58 +0000
Message-ID: <89572.c675141720@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-675141720
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The correct way is to do
> 
> ```
> else throw (traceSeq v "services.unbound.settings: unexpected type");
> ```

Done!
