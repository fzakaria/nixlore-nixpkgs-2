From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: succeed mount-pstore.service without backend
Date: Mon, 26 Jul 2021 16:18:07 +0000
Message-ID: <131587.c886842797@nixpkgs.nixlore.dev>
In-Reply-To: <131587@nixpkgs.nixlore.dev>
References: <131587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131587#issuecomment-886842797
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we even need this mount unit in the first place? systemd should just mount this automatically: https://github.com/systemd/systemd/commit/c06bf414042cd1bf94e0af63e9e2a0c291bfc546
