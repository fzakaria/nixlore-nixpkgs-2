From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.38.1 -> 4.4.0
Date: Wed, 18 Oct 2023 15:52:53 +0000
Message-ID: <257696.rc1364121781@nixpkgs.nixlore.dev>
In-Reply-To: <257696.rc1364061953@nixpkgs.nixlore.dev>
References: <257696@nixpkgs.nixlore.dev> <257696.rc1364061953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257696#discussion_r1364121781
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
> @@ -1,29 +1,82 @@
> [...]
> +, rabbitmq-c
>  , libesmtp
> +, rdkafka
>  }:
> -
> +let
> +  python-deps = ps: with ps; [
> +    pip

Addressed in #261862
