From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with tailscale and MagicDNS
Date: Mon, 07 Aug 2023 20:39:11 +0000
Message-ID: <247377.c1668548392@nixpkgs.nixlore.dev>
In-Reply-To: <247377@nixpkgs.nixlore.dev>
References: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377#issuecomment-1668548392
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've set `services.headscale.settings.dns_config.domains = [ "elnu.com" ]` on the headscale server (which is the base domain, headscale is running at `headscale.elnu.com`). I've tried setting `networking.search = [ "elnu.com" ]` as well and it's not making any difference. Any ideas?
