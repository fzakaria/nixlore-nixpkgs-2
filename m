From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Tue, 19 Apr 2022 09:00:08 +0000
Message-ID: <163477.rc852784827@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc837944360@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc837944360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r852784827
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aquasecurity";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Y++FWxADnj1W5S3VrAlJAnotFYb6biCPJ6dpQ0Nin8o=";
> +    fetchSubmodules = true;

I've set things up so I can run the tracee integration tests in a NixOS vm.
https://github.com/06kellyjac/nixpkgs/blob/tracee-integration/pkgs/tools/security/tracee/test.nix

Until RFC and we reach libbpf 1.0 it'll just be ran by hand

---

I also added a comment about this discussion above fetchSubmodules
