From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Thu, 15 Apr 2021 06:42:42 +0000
Message-ID: <119376.c820160185@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-820160185
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. ~~The problem with that is that qutebrowser also wants to know the underlying Chromium version, so that's something you'd need to update manually with every release of QtWebEngine.~~

edit: No, wait, nevermind. It has a mapping from (Py)QtWebEngine versions to Chromium versions hardcoded anyways, so it can just use that to override the QtWebEngine version number it gets via PyQtWebEngine.

Does Nix have a way to automatically set the version number in the wrapper though, without manual changes needed?
