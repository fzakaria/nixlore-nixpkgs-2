From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-backdate: init at 2023-07-19
Date: Wed, 19 Jul 2023 15:03:13 +0000
Message-ID: <244333.rc1268210757@nixpkgs.nixlore.dev>
In-Reply-To: <244333.patch.6ffb2cbeabbc@nixpkgs.nixlore.dev>
References: <244333@nixpkgs.nixlore.dev> <244333.patch.6ffb2cbeabbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244333#discussion_r1268210757
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-backdate/default.nix b/pkgs/applications/version-management/git-backdate/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rixx";
> +    repo = pname;
> +    rev = "8ba5a0eba04e5559be2e4b1b6e02e62b64ca4dd8";
> +    sha256 = "sha256-91cEGQ0FtoiHEZHQ93jPFHF2vLoeQuBidykePFHtrsY=";
> +  };
> +
> +  nativeBuildInputs = [

this way it gets automatically `patchShebangs`ed
```suggestion
  buildInputs = [
```
