From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: init at 1.1
Date: Mon, 31 May 2021 11:32:33 +0000
Message-ID: <125052.rc642420672@nixpkgs.nixlore.dev>
In-Reply-To: <125052.patch.1245d3b6a7ea@nixpkgs.nixlore.dev>
References: <125052@nixpkgs.nixlore.dev> <125052.patch.1245d3b6a7ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125052#discussion_r642420672
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clifm/default.nix b/pkgs/applications/misc/clifm/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  wrapBins = optionals withRemoteSupport [ sshfs curlftpfs cifs-utils ]
> +          ++ optionals withCompressionSupport [ atool archivemount cdrkit p7zip
> +                                                cdrtools ]
> +          ++ optional withIconSupport icons-in-terminal
> +          ++ extraDeps;
> +in stdenv.mkDerivation rec {
> +  pname = "clifm";
> +  version = "v1.1";

```suggestion
  version = "1.1";
```
