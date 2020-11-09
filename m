From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Mon, 09 Nov 2020 15:02:25 +0000
Message-ID: <102763.rc519879518@nixpkgs.nixlore.dev>
In-Reply-To: <102763.patch.4d8adccab694@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.patch.4d8adccab694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r519879518
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
> @@ -5,6 +5,7 @@
>    embedded-template = (builtins.fromJSON (builtins.readFile ./tree-sitter-embedded-template.json));
>    go = (builtins.fromJSON (builtins.readFile ./tree-sitter-go.json));
>    html = (builtins.fromJSON (builtins.readFile ./tree-sitter-html.json));
> +  java = (builtins.fromJSON (builtins.readFile ./tree-sitter-java.json));

Can we put this into a separate commit?
