From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam_mount: fix cryptmount options
Date: Sat, 20 May 2023 10:56:11 +0000
Message-ID: <232873.c1555886433@nixpkgs.nixlore.dev>
In-Reply-To: <232873@nixpkgs.nixlore.dev>
References: <232873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232873#issuecomment-1555886433
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the option is just for "general options" that should apply to all crypt mounts.

You can still define specific options in every volume tag.
