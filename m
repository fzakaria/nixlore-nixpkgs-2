From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Sat, 16 Oct 2021 20:41:01 +0000
Message-ID: <141803.c945004655@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-945004655
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also kind of wondering whether `gpu-driver` is just another fallacy in naming, and we should really be exposing something like, `/run/system-driver/` would be even more appropriate, as other hardware-accelerated devices such as tpus, fpga's, and others would also likely need to import "libraries which are determined by the system, and need to be available at runtime".
