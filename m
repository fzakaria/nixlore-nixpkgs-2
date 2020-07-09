From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp: init at 2020-07-07
Date: Thu, 09 Jul 2020 07:08:45 +0000
Message-ID: <92675.r445339642@nixpkgs.nixlore.dev>
In-Reply-To: <92675@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675#pullrequestreview-445339642
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not managed to get this working. But I could crash the server using emacs & eglot:
> [stderr] /-----------------------------------------------------------------------
[stderr] | Internal error: Uncaught exception.
[stderr] | ("invalid language id", { language_id = "tuareg" })
[stderr] | Raised at file "vendor/stdune/code_error.ml", line 9, characters 30-62
[stderr] | Called from file "ocaml-lsp-server/src/ocaml_lsp_server.ml", line 66, characters 12-31
[stderr] | Called from file "lsp/src/scheduler.ml", line 368, characters 29-51
[stderr] | Called from file "vendor/fiber/fiber.ml", line 165, characters 8-13
[stderr] \-----------------------------------------------------------------------
