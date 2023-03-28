From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zabbix: Add support for zabbix v6, update v5 and v4 to latest versions
Date: Tue, 28 Mar 2023 23:21:00 +0000
Message-ID: <223592.rc1151242370@nixpkgs.nixlore.dev>
In-Reply-To: <223592.patch.34eb88e5c234@nixpkgs.nixlore.dev>
References: <223592@nixpkgs.nixlore.dev> <223592.patch.34eb88e5c234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223592#discussion_r1151242370
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
> @@ -1,11 +1,18 @@
>  generic: {
> +  v60 = generic {
> +    version = "6.0.14";
> +    sha256 = "sha256-YxrVl12OBxkB/cEvlGR+mV7bTBe6nRi71wLCtZPCzlg=";
> +    vendorSha256 = null;

Should this be `null`?
