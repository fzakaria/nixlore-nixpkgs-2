From: "busti" <busti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation.oci-containers: follow podman-generated systemd units more closely
Date: Tue, 20 Dec 2022 21:16:42 +0000
Message-ID: <177406.c1360269973@nixpkgs.nixlore.dev>
In-Reply-To: <177406@nixpkgs.nixlore.dev>
References: <177406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177406#issuecomment-1360269973
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke rootless podman for me, since it now tries to write a cidfile to `/run/` which the podman user does not have permissions for.
