From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/docker: when enabled, net.ipv4.conf.default.forwarding not set to 1
Date: Tue, 04 May 2021 18:19:49 +0000
Message-ID: <118656.c832146819@nixpkgs.nixlore.dev>
In-Reply-To: <118656@nixpkgs.nixlore.dev>
References: <118656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118656#issuecomment-832146819
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I stumbled into the same issue. I had to manually run `sysctl net.ipv4.ip_forward=1` to regain container internet access.
