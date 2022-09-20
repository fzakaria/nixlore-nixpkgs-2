From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeswitch: init at 0.7.2
Date: Tue, 20 Sep 2022 07:59:51 +0000
Message-ID: <192009.rc975012944@nixpkgs.nixlore.dev>
In-Reply-To: <192009.patch.31857704c9c8@nixpkgs.nixlore.dev>
References: <192009@nixpkgs.nixlore.dev> <192009.patch.31857704c9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192009#discussion_r975012944
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubeswitch/default.nix b/pkgs/development/tools/kubeswitch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mv $out/bin/main $out/bin/switch
> +  '';
> +
> +  meta = with lib; {
> +    description = "The kubectx for operators";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/danielfoehrKn/kubeswitch";
> +    maintainers = with maintainers; [ bryanasdev000 ];

```suggestion
    maintainers = with maintainers; [ bryanasdev000 ];
    mainProgram = "switch";
```
