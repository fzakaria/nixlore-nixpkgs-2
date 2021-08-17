From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Tue, 17 Aug 2021 07:51:11 +0000
Message-ID: <134257.rc690123835@nixpkgs.nixlore.dev>
In-Reply-To: <134257.rc689221731@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.rc689221731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r690123835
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

I get it, but a reader might assume `SECRET` is a placeholder they need to fill with the actual values.
