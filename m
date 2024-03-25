From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Mon, 25 Mar 2024 12:03:12 +0000
Message-ID: <254916.rc1537479945@nixpkgs.nixlore.dev>
In-Reply-To: <254916.patch.bb69f630bf6c@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev> <254916.patch.bb69f630bf6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1537479945
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
> @@ -0,0 +1,74 @@
> [...]
> +  postInstall = ''
> +    mkdir $cmake
> +    install -Dm644 ${finalAttrs.src}/cmake/Findonnxruntime.cmake $cmake/
> +  '';
> +
> +  meta = with lib; {
> +    description = "MaaAssistantArknights stripped-down version of FastDeploy";
> +    homepage = "https://github.com/MaaAssistantArknights/FastDeploy/";

```suggestion
    homepage = "https://github.com/MaaAssistantArknights/FastDeploy";
```
