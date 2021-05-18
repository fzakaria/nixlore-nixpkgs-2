From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-csi: init at 3.3.1
Date: Tue, 18 May 2021 09:51:26 +0000
Message-ID: <123472.rc634224646@nixpkgs.nixlore.dev>
In-Reply-To: <123472.patch.68fe11fc8f4b@nixpkgs.nixlore.dev>
References: <123472@nixpkgs.nixlore.dev> <123472.patch.68fe11fc8f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123472#discussion_r634224646
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph-csi/default.nix b/pkgs/tools/filesystems/ceph-csi/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "3.3.1";
> +
> +  nativeBuildInputs = [ go ];
> +  buildInputs = [ ceph.dev ];
> +
> +  src = fetchFromGitHub {
> +    owner = "ceph";
> +    repo = "ceph-csi";

```suggestion
    repo = pname;
```
