From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.nvidia.powerManagement.enable` doesn't need `hardware.nvidia.prime.offload.enable`
Date: Mon, 18 Oct 2021 14:21:43 +0000
Message-ID: <139630.c945825314@nixpkgs.nixlore.dev>
In-Reply-To: <139630@nixpkgs.nixlore.dev>
References: <139630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139630#issuecomment-945825314
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whether or not it's a typo, nVidia's drivers have changed a fair bit since I authored this and every aspect of the file needs to be reviewed.

Removing the assertion would be a good start.
