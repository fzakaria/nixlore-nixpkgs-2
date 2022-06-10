From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bolt bolt.service not installed to systemd path
Date: Fri, 10 Jun 2022 22:49:09 +0000
Message-ID: <177208.c1152786179@nixpkgs.nixlore.dev>
In-Reply-To: <177208@nixpkgs.nixlore.dev>
References: <177208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177208#issuecomment-1152786179
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd services need to be installed through `systemd.packages` NixOS option – or you can use `services.hardware.bolt.enable = true;`, which will do that for you.
