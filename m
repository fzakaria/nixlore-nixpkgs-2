From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Mon, 12 Apr 2021 15:24:20 +0000
Message-ID: <93327.c817903371@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-817903371
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env --query is showing the version that you have installed but it doesn't have capabilities to search through git/channel history for previously existing versions to try install

kinda like on a rolling distro like arch you can see your package versions but you can't natively roll back, you need to manually install the package from Arch Linux Archive or an external tool that searches ALA and does it for you.
