From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Thu, 20 Jul 2023 11:55:41 +0000
Message-ID: <234672.rc1269356627@nixpkgs.nixlore.dev>
In-Reply-To: <234672.patch.29d91c803f41@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev> <234672.patch.29d91c803f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#discussion_r1269356627
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/stalwart/default.nix b/pkgs/servers/mail/stalwart/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  meta = with lib; {
> +    description = "Secure & Modern All-in-One Mail Server (IMAP, JMAP, SMTP";

```suggestion
    description = "Secure & Modern All-in-One Mail Server (IMAP, JMAP, SMTP)";
```
