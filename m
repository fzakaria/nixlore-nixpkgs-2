From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb_6 broken on unstable
Date: Thu, 20 Jul 2023 08:20:35 +0000
Message-ID: <244336.c1643489535@nixpkgs.nixlore.dev>
In-Reply-To: <244336@nixpkgs.nixlore.dev>
References: <244336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244336#issuecomment-1643489535
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the scons/config.log reveals that we probably need `hardeningDisable = [ "fortify3" ];`.
