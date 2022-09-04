From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Sun, 04 Sep 2022 14:32:50 +0000
Message-ID: <188265.rc962323964@nixpkgs.nixlore.dev>
In-Reply-To: <188265@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r962323964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/holochain-launcher-bin/default.nix b/pkgs/applications/misc/holochain-launcher-bin/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  meta = with lib; {
> +    description = "A cross-platform executable that launches a local Holochain conductor, and installs and opens apps";
> +    homepage = "https://github.com/holochain/launcher";
> +    maintainers = [ maintainers.steveej ];
> +    license = licenses.cal10;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = platforms.linux;
> +    mainProgram = "holochain-launcher";

```suggestion
```
when not having -bin suffix in pname we don't need this.
