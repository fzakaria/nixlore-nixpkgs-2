From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.consul2: init at 0.1.5
Date: Sun, 03 Nov 2024 11:41:45 +0000
Message-ID: <191068.rc1826962835@nixpkgs.nixlore.dev>
In-Reply-To: <191068.patch.96480216ec4c@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev> <191068.patch.96480216ec4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068#discussion_r1826962835
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/consul2/default.nix b/pkgs/development/python-modules/consul2/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # Some tests require Consul binaries.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Extended Python client for Consul";
> +    homepage = "https://github.com/poppyred/python-consul2";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jakubgs ];

```suggestion
  meta = {
    description = "Extended Python client for Consul";
    homepage = "https://github.com/poppyred/python-consul2";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ jakubgs ];
```
