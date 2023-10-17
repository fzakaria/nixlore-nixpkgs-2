From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Tue, 17 Oct 2023 11:05:45 +0000
Message-ID: <243288.rc1361930110@nixpkgs.nixlore.dev>
In-Reply-To: <243288.r1682028231@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.r1682028231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1361930110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -303,6 +303,8 @@
>  
>  - `dagger` was removed because using a package called `dagger` and packaging it from source violates their trademark policy.
>  
> +- `libpulsar` Python wrapper support has been removed and is now a standalone Python package `pythonPackages.pulsar`.

```suggestion
- `libpulsar` Python wrapper support has been removed and is now a standalone Python package `python3Packages.pulsar`.
```
otherwise we would suggest that it supports python2 which it surely doesn't
