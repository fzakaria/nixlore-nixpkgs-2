From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugins.fzf-fish: init at 5.6
Date: Tue, 09 Mar 2021 13:15:03 +0000
Message-ID: <115519.rc590357994@nixpkgs.nixlore.dev>
In-Reply-To: <115519.patch.97b64bd65e08@nixpkgs.nixlore.dev>
References: <115519@nixpkgs.nixlore.dev> <115519.patch.97b64bd65e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115519#discussion_r590357994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/clownfish.nix b/pkgs/shells/fish/plugins/clownfish.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "IlanCosman";
> +    repo = "clownfish";
> +    rev = "a0db28d8280d05561b8f48c0465480725feeca4c";
> +    sha256 = "04xvikyrdm6yxh588vbpwvm04fas76pa7sigsaqrip7yh021xxab";
> +  };
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
