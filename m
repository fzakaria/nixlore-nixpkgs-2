From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: 5.6.0 -> 6.0.0.1
Date: Sat, 29 May 2021 01:13:31 +0000
Message-ID: <124223.rc641869292@nixpkgs.nixlore.dev>
In-Reply-To: <124223.r671700540@nixpkgs.nixlore.dev>
References: <124223@nixpkgs.nixlore.dev> <124223.r671700540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124223#discussion_r641869292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/benchmark/papi/5.7.nix b/pkgs/development/libraries/science/benchmark/papi/5.7.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +  checkTarget = "test";
> +
> +  meta = with lib; {
> +    homepage = "https://icl.utk.edu/papi/";
> +    description = "PAPI provides the tool designer and application engineer with a consistent interface and methodology for use of the performance counter hardware found in most major microprocessors";

```suggestion
    description = "PAPI provides the tool designer and application engineer use of the performance counter hardware found in most major microprocessors";
```

This needs some shorting for description. It would be fine for longDescription
