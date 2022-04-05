From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-wireguard-exporter: incorporante changes in CLI arguments
Date: Tue, 05 Apr 2022 20:23:23 +0000
Message-ID: <165771.c1089295036@nixpkgs.nixlore.dev>
In-Reply-To: <165771@nixpkgs.nixlore.dev>
References: <165771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165771#issuecomment-1089295036
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, currently can't use `withRemoteIp = true;` in the module.
Causes:
`error: The argument '--export_remote_ip_and_port <export_remote_ip_and_port>' requires a value but none was supplied`
