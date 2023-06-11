From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kfilt: init at 0.0.8
Date: Sun, 11 Jun 2023 23:34:00 +0000
Message-ID: <236962.rc1225957815@nixpkgs.nixlore.dev>
In-Reply-To: <236962.patch.acd7f373d537@nixpkgs.nixlore.dev>
References: <236962@nixpkgs.nixlore.dev> <236962.patch.acd7f373d537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236962#discussion_r1225957815
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kfilt/default.nix b/pkgs/applications/networking/cluster/kfilt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command-line tool that filters Kubernetes resources";
> +    homepage = "https://github.com/ryane/kfilt";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.ryane ];
> +  };

```suggestion
  meta = {
    description = "Command-line tool that filters Kubernetes resources";
    homepage = "https://github.com/ryane/kfilt";
    license = lib.licenses.asl20;
    maintainers = [ lib.maintainers.ryane ];
  };
```
