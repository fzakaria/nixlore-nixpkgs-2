From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] innernet: init at 1.0.0
Date: Fri, 02 Apr 2021 19:36:31 +0000
Message-ID: <118007.c812680013@nixpkgs.nixlore.dev>
In-Reply-To: <118007@nixpkgs.nixlore.dev>
References: <118007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118007#issuecomment-812680013
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently playing around with the package and it looks like at least the `innernet-server` executable works as expected, except that hostnames probably won't resolve anywhere because `innernet` currently edits /etc/hosts (see tonarino/innernet#6). I'm currently compiling innernet for `aarch64-linux` to connect a second peer to my new innernet network and hopefully route some data through!
