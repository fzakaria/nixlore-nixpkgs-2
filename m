From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Mon, 11 Jan 2021 12:08:27 +0000
Message-ID: <108738.c757911021@nixpkgs.nixlore.dev>
In-Reply-To: <108738@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#issuecomment-757911021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 02:38:15.358 [panic][ERROR] thread 'main' panicked at 'running Ajour gui: GraphicsAdapterNotFound': src/gui/mod.rs:1053

Funny, that's basically how I started out, before I started patching the RPATH. Can you test the latest change? It adds all the libraries that I set the RPATH for to buildInputs.
