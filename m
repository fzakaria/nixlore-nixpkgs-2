From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sun, 07 May 2023 18:34:25 +0000
Message-ID: <211615.rc1186896251@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.8af064dbfad2@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.8af064dbfad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1186896251
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/braille-printer-app/default.nix b/pkgs/applications/printing/braille-printer-app/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OpenPrinting";
> +    repo = pname;
> +    rev = "9304787c0797c5d99a5a0d17493c9c2b21865bc8";
> +    hash = "sha256-kq1zIqp26I5/4De5PxvDEulhlzn5mQ2HnDNzO6H4Dac=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];

Could you make the list one dependency per line? It will make future diffs nicer to read and `git blame` easier to use.
