From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: make it socket-activated
Date: Tue, 27 Dec 2022 05:10:43 +0000
Message-ID: <207914.c1365616817@nixpkgs.nixlore.dev>
In-Reply-To: <207914@nixpkgs.nixlore.dev>
References: <207914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207914#issuecomment-1365616817
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz , I realized that you had disabled socket activation by default, but how about adding it back as an option? For workstations where you run a VM every now and then, there's not much point in always starting libvirtd.
