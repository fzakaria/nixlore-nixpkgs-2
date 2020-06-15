From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 15 Jun 2020 13:47:08 +0000
Message-ID: <90058.c644145529@nixpkgs.nixlore.dev>
In-Reply-To: <90058@nixpkgs.nixlore.dev>
References: <90058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90058#issuecomment-644145529
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this merged, `kombu` (and thus e.g. `cura`) will fail with a version dependency error on `amqp` in https://hydra.nixos.org/build/122252840#tabs-details

(I noticed it because i accidentally tried to build master.)
