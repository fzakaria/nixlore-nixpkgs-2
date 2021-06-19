From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: rename libvirtd group to libvirt
Date: Sat, 19 Jun 2021 18:04:45 +0000
Message-ID: <127364.c864443756@nixpkgs.nixlore.dev>
In-Reply-To: <127364@nixpkgs.nixlore.dev>
References: <127364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127364#issuecomment-864443756
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me.

Perhaps only show the warning when versionAtLeast 22.05 because, until then, you'll regularly see users who need their config to be compatible with 21.05 which won't get this patch.
