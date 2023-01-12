From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: 5.0.0-alpha12 -> 5.0.0-beta2
Date: Thu, 12 Jan 2023 03:15:57 +0000
Message-ID: <169328.c1379759235@nixpkgs.nixlore.dev>
In-Reply-To: <169328@nixpkgs.nixlore.dev>
References: <169328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169328#issuecomment-1379759235
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just mark it `meta.broken = stdenv.isDarwin && stdenv.isAarch64` (or something like that). Cause the bump doesn't appear to help. Is useful to mark the failure in a comment above.

Done, sorry it took a while. 

I couldn't find the error message on hydra, so I didn't add the suggested comment
