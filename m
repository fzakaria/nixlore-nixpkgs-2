From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Mon, 16 Aug 2021 07:14:03 +0000
Message-ID: <134257.rc689289765@nixpkgs.nixlore.dev>
In-Reply-To: <134257.rc689221731@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.rc689221731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689289765
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
> @@ -4,129 +4,194 @@
> [...]
> +  configs = [
> +    ''
> +    import Config
> +
> +    config :pleroma, Pleroma.Web.Endpoint,
> +      url: [host: "pleroma.example.net", scheme: "https", port: 443],
> +      http: [ip: {127, 0, 0, 1}, port: 4000],
> +      secret_key_base: "SECRET",

Agree.

[edit]: the GitHub ui is backstabbing me again. This was meant as a response for https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689221731
