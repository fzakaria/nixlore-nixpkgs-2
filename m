From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Fri, 09 Sep 2022 22:52:46 +0000
Message-ID: <190496.rc967527968@nixpkgs.nixlore.dev>
In-Reply-To: <190496.patch.bf5ddca465f1@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.patch.bf5ddca465f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r967527968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/kthxbye.nix b/pkgs/servers/monitoring/prometheus/kthxbye.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru.tests = {
> +    kthxbye = nixosTests.kthxbye;
> +  };
> +
> +  meta = with lib; {
> +    description = "Prometheus Alertmanager alert acknowledgement management daemon";
> +    homepage = "https://github.com/prymitive/kthxbye";
> +    downloadPage = "https://github.com/prymitive/kthxbye/releases";

```suggestion
```
thats only interesting when the download link is not obvious which is mostly the case for custom websites and proprietary stuff
