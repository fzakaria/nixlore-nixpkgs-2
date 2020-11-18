From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 18 Nov 2020 00:32:41 +0000
Message-ID: <102503.rc525616633@nixpkgs.nixlore.dev>
In-Reply-To: <102503.rc525392885@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev> <102503.rc525392885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#discussion_r525616633
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -55,6 +55,7 @@ rec {
>        # Misc boolean options
>        useAndroidPrebuilt = false;
>        useiOSPrebuilt = false;
> +      isRemarkable = false;

@jkopanski Suggested this to me. What's the alternative?
