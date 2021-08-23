From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vouch-proxy: init at 0.32.0
Date: Mon, 23 Aug 2021 08:00:50 +0000
Message-ID: <135395.rc693747728@nixpkgs.nixlore.dev>
In-Reply-To: <135395.patch.ab4f3c81c80b@nixpkgs.nixlore.dev>
References: <135395@nixpkgs.nixlore.dev> <135395.patch.ab4f3c81c80b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135395#discussion_r693747728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vouch-proxy/default.nix b/pkgs/servers/vouch-proxy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vouch";
> +    repo = "vouch-proxy";
> +    rev = "v${version}";
> +    sha256 = "sha256-thA3hsGNDifUc0XFsOB8cjJTrz4NY+NtK05a20AFzJ8=";
> +  };
> +  vendorSha256 = "sha256-ifH+420FIrib+zQtzzHtMMYd84BED+vgnRw4xToYIl4=";
> +  ldflags = [

```suggestion
  };

  vendorSha256 = "sha256-ifH+420FIrib+zQtzzHtMMYd84BED+vgnRw4xToYIl4=";

  ldflags = [
```
