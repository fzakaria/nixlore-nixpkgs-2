From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeron: init at 1.40.0
Date: Tue, 21 Mar 2023 00:58:17 +0000
Message-ID: <191663.rc1142806491@nixpkgs.nixlore.dev>
In-Reply-To: <191663.patch.b4cdd95f84cc@nixpkgs.nixlore.dev>
References: <191663@nixpkgs.nixlore.dev> <191663.patch.b4cdd95f84cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191663#discussion_r1142806491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/aeron/default.nix b/pkgs/servers/aeron/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      implementation 'org.asciidoctor:asciidoctorj:2.5.5'
> +      implementation 'org.eclipse.jgit:org.eclipse.jgit:5.13.1.202206130422-r'
> +    }
> +  '';
> +
> +in stdenv.mkDerivation rec {
> +
> +  inherit pname src version;

```suggestion
in stdenv.mkDerivation rec {
  inherit pname src version;
```
