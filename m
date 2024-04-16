From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcery: init at 1.15.0
Date: Tue, 16 Apr 2024 18:12:27 +0000
Message-ID: <244908.rc1567769607@nixpkgs.nixlore.dev>
In-Reply-To: <244908.patch.772fc787d154@nixpkgs.nixlore.dev>
References: <244908@nixpkgs.nixlore.dev> <244908.patch.772fc787d154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244908#discussion_r1567769607
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -23,6 +23,7 @@
>  , typst-preview
>  , autoPatchelfHook
>  , zlib
> +, libxcrypt-legacy

Recently has been documented the review criteria for `vscode-extensions`, you might find it useful:

> https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/README.md#conventions-for-adding-new-extensions

Consider:
> Move extension to a discrete directory whenever the extension needs extra parameters/packages (at top of the file) or other files (such as patches, update script, components). Global index file parameters/packages should be utilities shared by many extensions. Extension specific parameters/packages should not be in the global index page.
