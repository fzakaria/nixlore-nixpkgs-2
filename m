From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Sun, 26 Mar 2023 05:37:44 +0000
Message-ID: <222939.rc1148480436@nixpkgs.nixlore.dev>
In-Reply-To: <222939.r1357948551@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.r1357948551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148480436
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    sha256 = "RyVTdGnt4LbOyqYgSxbNpCYIFeYxgvlkDlFWN1Jw4DY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    makeWrapper
> +    pkgs.yarn
> +    pkgs.matrix-sdk-crypto-nodejs

```suggestion
    yarn
    matrix-sdk-crypto-nodejs
```
