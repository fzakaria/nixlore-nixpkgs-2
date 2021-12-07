From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager: init at 0.5.0
Date: Tue, 07 Dec 2021 10:28:27 +0000
Message-ID: <136693.rc763852876@nixpkgs.nixlore.dev>
In-Reply-To: <136693.rc763786049@nixpkgs.nixlore.dev>
References: <136693@nixpkgs.nixlore.dev> <136693.rc763786049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136693#discussion_r763852876
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/matrix-alertmanager/default.nix b/pkgs/servers/monitoring/matrix-alertmanager/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    chmod +x $out/libexec/matrix-alertmanager/node_modules/matrix-alertmanager/src/app.js
> +  '';
> +
> +  passthru.updateScript = callPackage ./update.nix {};
> +
> +  meta = with lib; {
> +    description = "Bot to receive Alertmanager webhook events and forward them to chosen rooms";
> +    homepage = "https://git.feneas.org/jaywink/matrix-alertmanager";

Whoops, yes
