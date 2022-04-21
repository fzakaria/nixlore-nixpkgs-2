From: "kmittman" <kmittman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: enable build on aarch64-linux for versions 11.0+
Date: Thu, 21 Apr 2022 22:04:13 +0000
Message-ID: <158350.c1105805652@nixpkgs.nixlore.dev>
In-Reply-To: <158350@nixpkgs.nixlore.dev>
References: <158350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158350#issuecomment-1105805652
X-GitHub-Login: kmittman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mschwaig  , @prusnak , @samuela 
I don't have a good answer other than "it's complicated". The CUDA toolkit builds labeled for `linux-aarch64` (L4T / Jetson) builds versus `linux-sbsa` (ARM64 server) are compiled with different options enabled/disabled. Currently, what is published in redistrib manifests is meant for servers, not Tegra boards. Hope that helps.
