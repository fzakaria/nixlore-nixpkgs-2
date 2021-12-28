From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Tue, 28 Dec 2021 17:59:36 +0000
Message-ID: <152474.c1002220460@nixpkgs.nixlore.dev>
In-Reply-To: <152474@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#issuecomment-1002220460
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be a naive suggestion, but given that it's asking for `SPIRV-Tools-opt`, have you tried adding [spirv-tools](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/spirv-tools/default.nix) to the build inputs?
