From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokuwiki: 2022-07-31a -> 2023-04-04
Date: Wed, 12 Apr 2023 13:26:47 +0000
Message-ID: <225883.c1505276664@nixpkgs.nixlore.dev>
In-Reply-To: <225883@nixpkgs.nixlore.dev>
References: <225883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225883#issuecomment-1505276664
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this should probably go into the nixos release notes as well

Done. I'm wondering if it'd be a good idea to also warn about the usage of the `htmlok` / `phpok` settings in the module? While we are _able_ to detect the usage of these options and inform users at build/deploy time (hopefully avoiding unplesant surprises), I am not sure if we should see this as our responsibility?
