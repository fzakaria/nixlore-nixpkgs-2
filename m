From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zabbix: Add support for zabbix v6, update v5 and v4 to latest versions
Date: Fri, 31 Mar 2023 22:00:43 +0000
Message-ID: <223592.rc1154942417@nixpkgs.nixlore.dev>
In-Reply-To: <223592.rc1151242370@nixpkgs.nixlore.dev>
References: <223592@nixpkgs.nixlore.dev> <223592.rc1151242370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223592#discussion_r1154942417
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

Oh. I'm not familiar enough with our `go` infrastructure off the top of my head to confirm... but the message seems pretty straight forward. Did you test that the specific package builds and runs for that version? If so I would suggest that we're good.
