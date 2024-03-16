From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: ssm-agent installed by default on Amazon Images
Date: Sat, 16 Mar 2024 10:19:46 +0000
Message-ID: <222637.c2001940057@nixpkgs.nixlore.dev>
In-Reply-To: <222637@nixpkgs.nixlore.dev>
References: <222637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222637#issuecomment-2001940057
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazon Image Builder support seems like a separate issue.

The fact that it uses a bunch of imperative SSM commands to do image builds seems directly in contradiction with how nix stuff works.

I don't think I will plan to support it any time soon. Just build your image with Nix and upload it with `nix run github:NixOS/amis#upload-ami`
