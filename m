From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Sat, 06 Mar 2021 13:25:56 +0000
Message-ID: <95863.rc588882201@nixpkgs.nixlore.dev>
In-Reply-To: <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r588882201
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pylode/default.nix b/pkgs/misc/pylode/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    requests
> +    six
> +    beautifulsoup4
> +  ];
> +
> +  meta = with lib; {
> +    description = "An OWL ontology documentation tool using Python and templating, based on LODE";
> +    homepage = "https://github.com/RDFLib/pyLODE";

Best practice now is to add a ``meta.changelog`` attribute if it exists.

```suggestion
    homepage = "https://github.com/RDFLib/pyLODE";
    changelog = "https://github.com/RDFlib/pyLODE...";
```
Or a more user-friendly documentation site if it exists, e.g. readthedocs
