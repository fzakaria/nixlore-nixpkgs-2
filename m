From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL programs segfault when used in combination with AMD GPUs
Date: Tue, 29 Mar 2022 22:26:05 +0000
Message-ID: <166315.c1082429288@nixpkgs.nixlore.dev>
In-Reply-To: <166315@nixpkgs.nixlore.dev>
References: <166315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166315#issuecomment-1082429288
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which specific GPU are we talking about? The recent Radeon cards are not supported by ROCm. In fact the latest ROCm readme does not list any consumer GPUs as supported at all, only workstation cards.
