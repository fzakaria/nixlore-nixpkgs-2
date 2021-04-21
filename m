From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-chglog: 0.9.1 -> 0.14.2
Date: Wed, 21 Apr 2021 18:42:08 +0000
Message-ID: <120097.c824276997@nixpkgs.nixlore.dev>
In-Reply-To: <120097@nixpkgs.nixlore.dev>
References: <120097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120097#issuecomment-824276997
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 on startup `ERROR  open .chglog/config.yml: no such file or directory`, I assume it's normal ? other than that LGTM.
 It's good practice to run preBuild/postBuild/preInstall/postInstall hooks when overriding default phases.
