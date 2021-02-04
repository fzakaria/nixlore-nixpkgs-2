From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clojure-lsp: migrate to GraalVM
Date: Thu, 04 Feb 2021 14:59:14 +0000
Message-ID: <111864.c773372413@nixpkgs.nixlore.dev>
In-Reply-To: <111864@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864#issuecomment-773372413
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the issue with the tests is that we are not using the same jar clojure-lsp use to build the native-image, I'll change the clojure-lsp release to provide that jar too
