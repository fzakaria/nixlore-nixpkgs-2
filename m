From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wyoming-piper: init at 0.0.3, wyoming-faster-whisper: init at 0.0.3
Date: Sat, 10 Jun 2023 04:05:27 +0000
Message-ID: <236875.rc1225070571@nixpkgs.nixlore.dev>
In-Reply-To: <236875.patch.f213f33f1565@nixpkgs.nixlore.dev>
References: <236875@nixpkgs.nixlore.dev> <236875.patch.f213f33f1565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236875#discussion_r1225070571
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
> @@ -0,0 +1,162 @@
> [...]
> +                "medium"
> +                "medium-int8"
> +              ];
> +              default = "tiny-int8";
> +              example = "medium-int8";
> +              description = mdDoc ''
> +                Name of the voice model to use. See the following website for samples:
> +                https://rhasspy.github.io/faster-whisper-samples/

This URL returns a 404 for me. Is this correct?
