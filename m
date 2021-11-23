From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: fix dataDir placement, add log & logFile options
Date: Tue, 23 Nov 2021 07:18:14 +0000
Message-ID: <147063.rc754848840@nixpkgs.nixlore.dev>
In-Reply-To: <147063.rc754837978@nixpkgs.nixlore.dev>
References: <147063@nixpkgs.nixlore.dev> <147063.rc754837978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147063#discussion_r754848840
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -253,6 +255,25 @@ in
> [...]
> +      log = mkOption {
> +        type = types.enum ["stdout" "file" "syslog"];
> +        default = "syslog";
> +        description = ''
> +          Logs destination: stdout, file, syslog (stdout if not set or invalid)
> +          (if daemon, stdout/unspecified are replaced by file in some cases)
> +
> +          We default to "syslog" as it is a service

Thank you
Fixed
