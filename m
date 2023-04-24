From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: fix diskless VMs
Date: Mon, 24 Apr 2023 23:37:26 +0000
Message-ID: <228047.r1398940891@nixpkgs.nixlore.dev>
In-Reply-To: <228047@nixpkgs.nixlore.dev>
References: <228047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228047#pullrequestreview-1398940891
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually this appears to have broken other things.  A NixOS test node with no options set now says "error: No device specified for mount point ‘/’.".
