From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: apply patch to fix delay_span_bug ICE
Date: Tue, 07 Feb 2023 14:33:38 +0000
Message-ID: <214792.c1420875925@nixpkgs.nixlore.dev>
In-Reply-To: <214792@nixpkgs.nixlore.dev>
References: <214792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214792#issuecomment-1420875925
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How urgent is the OpenSSL update? Looking at hydra, the regression doesn't seem to effect much more packages, perhaps we can just add back rust 1.66 for vector if we can't apply the patch in time?
