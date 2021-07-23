From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Fri, 23 Jul 2021 17:42:57 +0000
Message-ID: <131262.c885797496@nixpkgs.nixlore.dev>
In-Reply-To: <131262@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#issuecomment-885797496
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on linux using neovim with lspconfig
```
require'lspconfig'.java_language_server.setup {
    cmd = {"/nix/store/spnkfdwa630vfv3zqdwix0qa2zy5752x-java-language-server-0.2.38/share/java/java-language-server/lang_server_linux.sh"},
    on_attach=on_attach,
    root_dir= require'lspconfig/util'.path.dirname,
}
```
