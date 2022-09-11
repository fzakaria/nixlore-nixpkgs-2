From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zbctl: init at 8.0.6
Date: Sun, 11 Sep 2022 00:19:53 +0000
Message-ID: <190114.rc967718853@nixpkgs.nixlore.dev>
In-Reply-To: <190114.patch.de5fe798a8c5@nixpkgs.nixlore.dev>
References: <190114@nixpkgs.nixlore.dev> <190114.patch.de5fe798a8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190114#discussion_r967718853
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/zbctl/default.nix b/pkgs/tools/admin/zbctl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    homepage = "https://docs.camunda.io/docs/apis-clients/cli-client/";
> +    downloadPage = "https://github.com/camunda/zeebe/releases";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.asl20;
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];
> +    maintainers = with maintainers; [ thetallestjj ];
> +    longDescription =
> +      ''  A command line interface for Camunda Platform 8 designed to create and read resources inside a Zeebe broker.

```suggestion
    longDescription = ''
      A command line interface for Camunda Platform 8 designed to create and read resources inside a Zeebe broker.
```
Looks a bit more consistent
