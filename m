From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsrm: init at 0.4.0
Date: Fri, 20 May 2022 22:42:02 +0000
Message-ID: <173742.rc878581751@nixpkgs.nixlore.dev>
In-Reply-To: <173742.patch.1a4c30a35384@nixpkgs.nixlore.dev>
References: <173742@nixpkgs.nixlore.dev> <173742.patch.1a4c30a35384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173742#discussion_r878581751
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awsrm/default.nix b/pkgs/tools/admin/awsrm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "sha256-CldEAeiFH7gdFNLbIe/oTzs8Pdnde7EqLr7vP7SMDGU=";
> +
> +  ldflags = [ "-s" "-w" "-X github.com/jckuester/awsrm/internal.version=${version}" "-X github.com/jckuester/awsrm/internal.commit=${src.rev}" "-X github.com/jckuester/awsrm/internal.date=unknown" ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = " A remove command for AWS resources ";

```suggestion
    description = "A remove command for AWS resources";
```
