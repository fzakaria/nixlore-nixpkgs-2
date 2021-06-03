From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] RFC42 style knot config
Date: Thu, 03 Jun 2021 19:19:02 +0000
Message-ID: <125543.c854115890@nixpkgs.nixlore.dev>
In-Reply-To: <125543@nixpkgs.nixlore.dev>
References: <125543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125543#issuecomment-854115890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only had a quick look so far, but I don't see it ordering the sections.  Explanation from my draft PR:
>             # We output the config section in the upstream-mandated order.
>             # Ordering is important due to forward-references not being allowed.
