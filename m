From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: do no depend on buildPackages.pipewire
Date: Thu, 28 Jul 2022 11:08:47 +0000
Message-ID: <183193.c1197999512@nixpkgs.nixlore.dev>
In-Reply-To: <183193@nixpkgs.nixlore.dev>
References: <183193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183193#issuecomment-1197999512
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we can bug upstream to make it possible to only build the required tool(s).

Wayland is an example of this working well in practice.  You can even build wayland-scanner on Darwin I think.
