From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_legacy: init and use
Date: Sun, 04 Dec 2022 08:36:44 +0000
Message-ID: <202126.c1336350228@nixpkgs.nixlore.dev>
In-Reply-To: <202126@nixpkgs.nixlore.dev>
References: <202126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202126#issuecomment-1336350228
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need some way forward.  This breaks really many builds (roughly 1000*2).

I could simply put the `rm` line back as `optionalString stdenv.isDarwin`, but perhaps it would be better if someone checked that we're not leaving some big problem in there.
