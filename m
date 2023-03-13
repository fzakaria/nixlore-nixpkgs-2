From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove allowSubstitutes = false from core modules
Date: Mon, 13 Mar 2023 19:05:01 +0000
Message-ID: <221041.c1466788001@nixpkgs.nixlore.dev>
In-Reply-To: <221041@nixpkgs.nixlore.dev>
References: <221041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221041#issuecomment-1466788001
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea would be a config to `nixpkgs` like `alwaysAllowSubstitutes` where, if it's true, it just flips the value for any derivations which would set it.
