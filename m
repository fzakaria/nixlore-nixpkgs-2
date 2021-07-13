From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal: init 1.10.5
Date: Tue, 13 Jul 2021 20:41:20 +0000
Message-ID: <130099.rc669094997@nixpkgs.nixlore.dev>
In-Reply-To: <130099.patch.fe7409246ad4@nixpkgs.nixlore.dev>
References: <130099@nixpkgs.nixlore.dev> <130099.patch.fe7409246ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130099#discussion_r669094997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporal/default.nix b/pkgs/applications/networking/cluster/temporal/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "sha256-+rU/Tn3k/VmAgZl169tVZsRf5SL4bI9r3p1svVfKN2E=";
> +  };
> +
> +  vendorSha256 = "sha256-jbQPhGfZPPxjYTSJ9wMLzQIOhAwxJZypRzqwL421RfM=";
> +
> +  doCheck = false; # Errors:
> +                   #  > === RUN   TestNamespaceHandlerGlobalNamespaceDisabledSuite
> +                   # gocql: unable to dial control conn 127.0.0.1:9042: dial tcp 127.0.0.1:9042: connect: connection refused

```suggestion
  # Errors:
  #  > === RUN   TestNamespaceHandlerGlobalNamespaceDisabledSuite
  # gocql: unable to dial control conn 127.0.0.1:9042: dial tcp 127.0.0.1:9042: connect: connection refused
  doCheck = false;
```
