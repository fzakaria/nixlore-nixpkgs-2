From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: revert #221707 if stdenv.hostPlatform.isPower
Date: Thu, 20 Jul 2023 04:11:19 +0000
Message-ID: <244436.c1643106035@nixpkgs.nixlore.dev>
In-Reply-To: <244436@nixpkgs.nixlore.dev>
References: <244436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244436#issuecomment-1643106035
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should just keep this unconditionally and add a note about why it's important? Also, do you know why the built kernel includes the sources path at all? That sounds like a reproducibility nightmare for more conventional distros...
