From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Sun, 25 Oct 2020 18:21:47 +0000
Message-ID: <101179.rc511631083@nixpkgs.nixlore.dev>
In-Reply-To: <101179.rc511602561@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev> <101179.rc511602561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#discussion_r511631083
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json b/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json
> @@ -1,24 +1,25 @@
> [...]
> -		"vscode-debugadapter-testsupport": "^1.35.0",
> -		"vscode-debugprotocol": "^1.35.0",
> -		"webpack": "^4.39.1",
> -		"webpack-cli": "^3.3.7",
> -		"yauzl": "^2.10.0"
> -	}
> +  "name": "vscode-lldb",
> +  "version": "1.5.3",

Fixed
