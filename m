From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard client unstoppable?
Date: Wed, 27 Jan 2021 01:35:25 +0000
Message-ID: <110559.c767947970@nixpkgs.nixlore.dev>
In-Reply-To: <110559@nixpkgs.nixlore.dev>
References: <110559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110559#issuecomment-767947970
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h Is there a way to prevent autostart on wg-quick? I unsuccessfully tried in removing `wantedBy` from the service.
To imagine, I have a VPN that used only for company work only, the current service is auto-start at boot and that really an inconvenient. I will file a bug report and maybe a PR about option to remove "multi-user.target" from `wantedBy` if that a valid point.
