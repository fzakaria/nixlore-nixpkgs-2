From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove docker-preloader module and test
Date: Tue, 30 Sep 2025 17:09:18 +0000
Message-ID: <93791.c3353088331@nixpkgs.nixlore.dev>
In-Reply-To: <93791@nixpkgs.nixlore.dev>
References: <93791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93791#issuecomment-3353088331
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps anyone, this functionality can be replicated now instead with `oci-containers.containers` it seems:

```
    oci-containers.containers = {
      nginx = {
        image = "docker.io/library/nginx:1.27";
      };
    };
````

https://stackoverflow.com/questions/79779245/how-can-i-declaratively-load-docker-images-in-nixos/79779352#79779352
