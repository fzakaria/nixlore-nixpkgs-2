From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Sun, 26 Mar 2023 05:02:33 +0000
Message-ID: <222939.rc1148476947@nixpkgs.nixlore.dev>
In-Reply-To: <222939@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148476947
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -332,6 +332,11 @@ in mkLicense lset) ({
>      fullName = "Common Public License 1.0";
>    };
>  
> +  csl = {
> +    fullName = "Cooperative Software License";

```suggestion
    fullName = "Cooperative Software License";
    free = false;
```

The cooperative software license is not a free software license. I'm not sure whether we can set `redistributable`. In general, it doesn't allow redistribution, but if there is no commercial advantage, it should be fine (which I think suffices for distribution via the nixos binary caches, but I'm not a lawyer).
