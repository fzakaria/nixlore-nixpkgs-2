From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: explicitly disable __contentAddressed
Date: Tue, 02 May 2023 19:32:46 +0000
Message-ID: <225264.c1532036315@nixpkgs.nixlore.dev>
In-Reply-To: <225264@nixpkgs.nixlore.dev>
References: <225264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225264#issuecomment-1532036315
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks caching for nix 2.3.16, because it creates an .drv file that has __contentAddressed as an environment variable, which makes $out different.
