From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya: 0.7.1 -> 0.7.3
Date: Tue, 02 May 2023 12:35:50 +0000
Message-ID: <229320.rc1182488275@nixpkgs.nixlore.dev>
In-Reply-To: <229320.rc1181748466@nixpkgs.nixlore.dev>
References: <229320@nixpkgs.nixlore.dev> <229320.rc1181748466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229320#discussion_r1182488275
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -10,37 +10,45 @@
>  , libiconv
>  , openssl
>  , notmuch
> +, withRusttlsTls ? true
> +, withRusttlsNativeCerts ? withRusttlsTls
> +, withNativeTls ? false

Would 100% disagree that that’s more readable as acronyms/initialism have meaning in their casing, but that’s why I left a _comment_ instead of _request changes_ (meaning do as you believe).
