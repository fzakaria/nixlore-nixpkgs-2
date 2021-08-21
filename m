From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeroc-ice-36: 3.6.3 -> 3.6.5, fix; zeroc-ice: 3.7.2 -> 3.7.6, enable tests; both: clarify license
Date: Sat, 21 Aug 2021 16:22:03 +0000
Message-ID: <135087.rc693373534@nixpkgs.nixlore.dev>
In-Reply-To: <135087.patch.9d71711aec86@nixpkgs.nixlore.dev>
References: <135087@nixpkgs.nixlore.dev> <135087.patch.9d71711aec86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135087#discussion_r693373534
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -91,7 +91,7 @@ let
>        concatImapStringsSep makeSearchPath makeSearchPathOutput
>        makeLibraryPath makeBinPath optionalString
>        hasInfix hasPrefix hasSuffix stringToCharacters stringAsChars escape
> -      escapeShellArg escapeShellArgs replaceChars lowerChars
> +      escapeShellArg escapeShellArgs escapeRegex replaceChars lowerChars

If there was a reason for this not being included, I don't understand what it was.
