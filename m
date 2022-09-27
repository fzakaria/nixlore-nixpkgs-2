From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Tue, 27 Sep 2022 23:16:36 +0000
Message-ID: <193081.rc981803410@nixpkgs.nixlore.dev>
In-Reply-To: <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev> <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#discussion_r981803410
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/portableservice.section.md b/doc/builders/images/portableservice.section.md
> @@ -0,0 +1,64 @@
> [...]
> +* Stricter default security policies, i.e. sandboxing of applications.
> +
> +This allows to use the benefits of nix, to build images for use on many recent Linux distributions.
> +
> +The primary tool for interacting with Portable Services is `portablectl`,
> +and they are managed by the `systemd-portabled` system service.
> +
> +> **_NOTE:_** Portable services were introduced and only supported since systemd 239 (released on 2018-06-22).

```suggestion
:::{.note}
Portable services are supported starting with systemd 239 (released on 2018-06-22).
:::
```
