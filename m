From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: remove invalid config keyword
Date: Mon, 05 Jun 2023 13:22:27 +0000
Message-ID: <226919.c1576796249@nixpkgs.nixlore.dev>
In-Reply-To: <226919@nixpkgs.nixlore.dev>
References: <226919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226919#issuecomment-1576796249
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the `use` option is deprecated by ddclient as well, could we maybe go a step further and replace the `use` module option by `usev4` and `usev6` options that set the respective ddclient options? Then, `usev4` could default to `webv4` and `usev6` to `webv6`.

i didn't get it to work with webv4 whereas just deleting the `useipv6` option worked for me.
