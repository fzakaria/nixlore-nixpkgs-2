From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Thu, 15 Oct 2020 07:19:22 +0000
Message-ID: <100433.c708953401@nixpkgs.nixlore.dev>
In-Reply-To: <100433@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#issuecomment-708953401
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm - I wasn't entirely sure, just thinking out loudly.

If this is shown inside the activation script, it already gives quite a lot of information.

Maybe if we combine it with a 21.03 release note entry explaining the change, and a "make sure you're running a kernel with support for alternative interface names (5.8+)" at the end, that should be enough to connect the dots?
