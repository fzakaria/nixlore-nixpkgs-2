From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] R: 4.2.2 -> 4.2.3
Date: Mon, 20 Mar 2023 01:19:43 +0000
Message-ID: <221546.c1475477209@nixpkgs.nixlore.dev>
In-Reply-To: <221546@nixpkgs.nixlore.dev>
References: <221546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221546#issuecomment-1475477209
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the rPackages tree seems pretty healthy, with the exception of Rhdf5lib which affects 549 packages. I tried patching it to use the nixpkgs supplied hdf5 & libaec but there's some more stuff to fix (rhdf5filters) before rhdf5 builds. Worth fixing before merging? hdf5 is probably important to a large number of users.
