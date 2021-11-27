From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage1: copy initrd secrets into place after special mounts
Date: Sat, 27 Nov 2021 13:10:50 +0000
Message-ID: <129449.c980602785@nixpkgs.nixlore.dev>
In-Reply-To: <129449@nixpkgs.nixlore.dev>
References: <129449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129449#issuecomment-980602785
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would that approach be secure in any way? Your initrd is usually unencrypted and so are the secrets inside. Since your secrets are already in your unencrypted initrd in your unencrypted /boot, why not store them in your regular filesystem as well?
