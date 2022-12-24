From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Sat, 24 Dec 2022 14:43:19 +0000
Message-ID: <207552.c1364540077@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1364540077
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, you can get https://github.com/NixOS/nixpkgs/pull/204125 's mesa an stuff its `drivers` output into `hardware.opengl.package` That works just fine for me and doesn't require any builds other than mesa.
