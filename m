From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 22 Jul 2021 00:50:34 +0000
Message-ID: <130297.rc674434781@nixpkgs.nixlore.dev>
In-Reply-To: <130297.rc674387384@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.rc674387384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r674434781
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -91,6 +96,17 @@ in {
> [...]
> +      listenAddress = mkOption {
> +        default = "127.0.0.1";
> +        type = types.str;
> +        description = ''
> +          The IP address on which the server is listening.
> +
> +          When changing listen IPs, also consider
> +          <option>services.plausible.erlang.vmListenAddress</option> and

> I'd strongly prefer to use `<xlink linkend="opt-services.plausible.etc"/>` here as this makes links clickable :)

You mean `<xref` I think. Good idea, I forgot about it. Done.
