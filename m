From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Mon, 13 Dec 2021 09:06:23 +0000
Message-ID: <137003.rc767527685@nixpkgs.nixlore.dev>
In-Reply-To: <137003.rc750215767@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.rc750215767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r767527685
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jigasi.nix b/nixos/modules/services/networking/jigasi.nix
> @@ -0,0 +1,230 @@
> [...]
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = ''
> +        File containing environment variables to be passed to the jigasi service,
> +        in which secret tokens can be specified securely by defining values for
> +        <literal>JIGASI_SIPUSER</literal>,
> +        <literal>JIGASI_SIPPWD</literal> and
> +        <literal>JIGASI_SIPSERVER</literal>.

Resolved in f4b4a57aec1
