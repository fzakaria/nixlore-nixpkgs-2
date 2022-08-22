From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable AMD touchpads with kernel 5.18.18+
Date: Mon, 22 Aug 2022 16:56:45 +0000
Message-ID: <185890.c1222637498@nixpkgs.nixlore.dev>
In-Reply-To: <185890@nixpkgs.nixlore.dev>
References: <185890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185890#issuecomment-1222637498
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this on 5.18.18.

AMD laptop touchpad stopped working on update, and:
`CONFIG_PINCTRL=y`
`#CONFIG_PINCTRL_AMD is not set`

Setting the config option fixes the touchpad, and it doesn't happen on Linux 5.18.16.
