From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.1.2 -> 8.2.0
Date: Wed, 02 Aug 2023 10:11:16 +0000
Message-ID: <244468.c1661934866@nixpkgs.nixlore.dev>
In-Reply-To: <244468@nixpkgs.nixlore.dev>
References: <244468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244468#issuecomment-1661934866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin: `curlHTTP3` broke.  I suspect it will need some tweaks around ngtcp2 and nghttp3 versions.
  https://hydra.nixos.org/build/229854064/nixlog/2/tail
  https://github.com/curl/curl/commit/993b14900ac1b6b6c153003ffc5cbccb39eef2ea
  
I hope these breakages will improve after the soon-to-come ngtcp2 1.0.
