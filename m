From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: init at 1.2.6
Date: Sat, 10 Dec 2022 22:46:55 +0000
Message-ID: <205140.rc1045145571@nixpkgs.nixlore.dev>
In-Reply-To: <205140.patch.d9fe904a1453@nixpkgs.nixlore.dev>
References: <205140@nixpkgs.nixlore.dev> <205140.patch.d9fe904a1453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205140#discussion_r1045145571
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation-de/default.nix b/pkgs/applications/emulators/emulationstation-de/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "emulationstation-de";
> +  version = "1.2.6";
> +
> +  src = fetchFromGitLab {
> +    owner  = "es-de";
> +    repo   = "emulationstation-de";
> +    rev    = "v${version}";
> +    sha256 = "BiQnHtcKheEhwp0KKy9BCDIuZuAjmS8tWNyNw4nl5Fk=";

```suggestion
  src = fetchFromGitLab {
    owner = "es-de";
    repo = "emulationstation-de";
    rev = "v${version}";
    sha256 = "BiQnHtcKheEhwp0KKy9BCDIuZuAjmS8tWNyNw4nl5Fk=";
```
