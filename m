From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: Disable PrivateTmp setting for Netdata service
Date: Tue, 29 Jun 2021 08:08:31 +0000
Message-ID: <127382.c870376449@nixpkgs.nixlore.dev>
In-Reply-To: <127382@nixpkgs.nixlore.dev>
References: <127382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127382#issuecomment-870376449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They acknowledged the bug but they have not provided a change yet. This patch should work for us: https://github.com/Mic92/netdata/commit/c9fc2b7bf5fdfc5d1ca01284aad86ea97c21bccc
Since our systemd configuration will make sure `/run/netdata` exists and is writeable. I don't think I can upstream this change as it is since it might not work on other platforms netdata supports but I think it is a good start. Could you maybe just add this patch instead?
