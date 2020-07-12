From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 20.0.8 -> 20.1.3
Date: Sun, 12 Jul 2020 16:36:35 +0000
Message-ID: <92977.r446893011@nixpkgs.nixlore.dev>
In-Reply-To: <92977@nixpkgs.nixlore.dev>
References: <92977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92977#pullrequestreview-446893011
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by overriding `hardware.opengl.package` and everything still works (I tested Sway, glxgears, and VA-API).

Tested driver (r600): Mesa Gallium driver 20.1.3 for AMD CAYMAN (DRM 2.50.0 / 5.4.47, LLVM 9.0.1)

Reviewed-by: primeos <primeos@users.noreply.github.com>
