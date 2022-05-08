From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtctl: init at 0.52.0
Date: Sun, 08 May 2022 08:01:18 +0000
Message-ID: <171734.rc867451697@nixpkgs.nixlore.dev>
In-Reply-To: <171734.patch.7b23aa3b8720@nixpkgs.nixlore.dev>
References: <171734@nixpkgs.nixlore.dev> <171734.patch.7b23aa3b8720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171734#discussion_r867451697
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/kubevirt/default.nix b/pkgs/tools/virtualization/kubevirt/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    command = "virtctl version --client";
> +    version = "v${version}";
> +  };
> +
> +  meta = with lib; {
> +    description = "Client tool to use advanced features such as console access";
> +    homepage = "https://kubevirt.io/";
> +    license = licenses.apsl20;





```suggestion
    license = licenses.asl20;
```

The license is [Apache License 2.0](https://github.com/kubevirt/kubevirt/blob/main/LICENSE) not "Apple Public Source License 2.0".
