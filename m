From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Thu, 29 Oct 2020 15:33:04 +0000
Message-ID: <101533.rc514353874@nixpkgs.nixlore.dev>
In-Reply-To: <101533.rc511609050@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev> <101533.rc511609050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#discussion_r514353874
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "diagrams";
> +  version = "0.17.0";
> +  disabled = ! isPy3k;
> +
> +  # TODO consider packaging from Github: https://github.com/mingrammer/diagrams

You can see my (stalled) progress on packaging from GitHub here: https://github.com/NixOS/nixpkgs/pull/102060

@evanjs also had what is probably a terrible idea for tests, which is to 'cherry-pick' just the tests from GitHub...
