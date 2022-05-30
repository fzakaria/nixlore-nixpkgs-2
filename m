From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kustomize-sops: "ksops-exec kind is deprecated"
Date: Mon, 30 May 2022 21:12:57 +0000
Message-ID: <175515.c1141479727@nixpkgs.nixlore.dev>
In-Reply-To: <175515@nixpkgs.nixlore.dev>
References: <175515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175515#issuecomment-1141479727
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working for me:


```
installPhase = ''
      mkdir -p $out/lib/viaduct.ai/v1/ksops/
      mv $GOPATH/bin/kustomize-sops $out/lib/viaduct.ai/v1/ksops/ksops
    '';
```

No idea if you need to support old versions of kustomize.
