From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Xsessions rework
Date: Sun, 31 Jan 2021 02:49:12 +0000
Message-ID: <102322.c770316038@nixpkgs.nixlore.dev>
In-Reply-To: <102322@nixpkgs.nixlore.dev>
References: <102322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102322#issuecomment-770316038
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code-wise LGTM. Please rebase on `master`.
One concern is renaming option from `config.services.xserver.displayManager.session` to `config.services.xserver.displayManager.dmSession`, which may break existing customizations. I'm not sure about compatibility policy of NixOS configuration file.
