From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serverspec: init at 2.42.2
Date: Wed, 26 Apr 2023 18:28:09 +0000
Message-ID: <226890.rc1178248869@nixpkgs.nixlore.dev>
In-Reply-To: <226890.patch.3dbeca1c7d74@nixpkgs.nixlore.dev>
References: <226890@nixpkgs.nixlore.dev> <226890.patch.3dbeca1c7d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226890#discussion_r1178248869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/serverspec/default.nix b/pkgs/tools/misc/serverspec/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  passthru.updateScript = bundlerUpdateScript "serverspec";
> +
> +  meta = with lib; {
> +    description = "RSpec tests for your servers configured by CFEngine, Puppet, Ansible, Itamae or anything else";
> +    homepage = "https://serverspec.org/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dylanmtaylor ];
> +    platforms = platforms.unix;

```suggestion
```
that is set by default
