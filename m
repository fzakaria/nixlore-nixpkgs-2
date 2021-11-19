From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares: init at 126
Date: Fri, 19 Nov 2021 21:58:25 +0000
Message-ID: <146443.rc753557062@nixpkgs.nixlore.dev>
In-Reply-To: <146443.patch.b83dac8bd165@nixpkgs.nixlore.dev>
References: <146443@nixpkgs.nixlore.dev> <146443.patch.b83dac8bd165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146443#discussion_r753557062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ares/default.nix b/pkgs/misc/emulators/ares/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  };
> +
> +  parallel-rdp = fetchFromGitHub {
> +    owner = "Themaister";
> +    repo = "parallel-rdp-standalone";
> +    rev = "0dcebe11ee79288441e40e145c8f340d81f52316";
> +    sha256 = "1avp4wyfkhk5yfjqx5w3jbqghn2mq5la7k9248kjmnp9n9lip6w9";
> +    fetchSubmodules = true;

repo has no submodules https://github.com/Themaister/parallel-rdp-standalone
