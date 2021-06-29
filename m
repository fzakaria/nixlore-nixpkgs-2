From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS Client VPN for Linux
Date: Tue, 29 Jun 2021 07:49:38 +0000
Message-ID: <128022.c870360594@nixpkgs.nixlore.dev>
In-Reply-To: <128022@nixpkgs.nixlore.dev>
References: <128022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128022#issuecomment-870360594
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mcwitt meanwhile if you need to access vpn under linux, you can refer to my commit: https://github.com/ivankovnatsky/aws-vpn-client/commit/af6beb86f46ea1b10c7c6d8bbe98d718c6f8feeb

and overlay with patched openvpn: https://github.com/ivankovnatsky/nixos-config/blob/main/system/overlays/openvpn.nix
