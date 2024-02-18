From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sun, 18 Feb 2024 23:31:30 +0000
Message-ID: <260745.rc1493875310@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1489567276@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1489567276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1493875310
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix

> It's unexpected that x86_64-darwin breaks however; @cbourjau could you confirm this is the same error as would be (hopefully) fixed after staging?

Yes, looks very much like the error in question!
