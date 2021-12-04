From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sat, 04 Dec 2021 06:54:38 +0000
Message-ID: <147596.c985980888@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-985980888
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waydroid should create `/data/data/` automatically at boot, if it's missing. I think lxc/Waydroid got confused when it tried mounting the container's filesystem. It seems Android doesn't like it when its `/data` is a tmpfs. I don't think `/home/maralorn/.local/share/waydroid/data` should be on a tmpfs?
