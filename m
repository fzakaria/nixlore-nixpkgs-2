From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Wed, 27 Jan 2021 14:01:06 +0000
Message-ID: <110930.rc565330138@nixpkgs.nixlore.dev>
In-Reply-To: <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev> <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930#discussion_r565330138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ec2-utils/default.nix b/pkgs/tools/virtualization/amazon-ec2-utils/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    install -m755 ec2udev-vbd $out/sbin/
> +    install -m755 ec2udev-vcpu $out/sbin/
> +
> +    chmod +x $out/sbin/*
> +
> +    mkdir -p $out/lib/udev/
> +
> +    install -m755 ec2nvme-nsid $out/lib/udev/

```suggestion

    install -Dm755 ec2nvme-nsid $out/lib/udev/
```
