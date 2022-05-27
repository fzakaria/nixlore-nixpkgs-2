From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MoniqueMonosynth: init at 2022-05-02
Date: Fri, 27 May 2022 17:03:22 +0000
Message-ID: <174801.rc883792062@nixpkgs.nixlore.dev>
In-Reply-To: <174801.patch.67498d470f62@nixpkgs.nixlore.dev>
References: <174801@nixpkgs.nixlore.dev> <174801.patch.67498d470f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174801#discussion_r883792062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/MoniqueMonosynth/default.nix b/pkgs/applications/audio/MoniqueMonosynth/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    repo = "JUCE";
> +    rev = "5106d9d77b892c22afcb9379c13982f270429e2e";
> +    hash = "sha256-bpZJ5NEDRfMtmx0RkKQFZWqS/SnYAFRhrDg9MSphh4c=";
> +  };
> +in
> +stdenv.mkDerivation {
> +  # Use TitleCase to align with the binary name
> +  pname = "MoniqueMonosynth";

```suggestion
  pname = "monique-monosynth";
```
