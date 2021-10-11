From: "markpash" <markpash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Mon, 11 Oct 2021 20:00:20 +0000
Message-ID: <141284.c940401154@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-940401154
X-GitHub-Login: markpash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some quick googling took me to this patch series that demonstrates some Kconfig that reduces overall sizes when using BTF. We should experiment with them. https://patches.linaro.org/patch/318424/
