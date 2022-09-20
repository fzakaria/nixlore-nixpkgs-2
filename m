From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Tue, 20 Sep 2022 00:00:23 +0000
Message-ID: <191974.c1251690290@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1251690290
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thought: is there any security concern to make it runs on `root` and control its capabilities instead of using `sudo`-like programs? Since we are running it in `systemd`, resource&permission control would be easier.
