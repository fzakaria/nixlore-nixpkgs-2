From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Mon, 27 Sep 2021 08:34:04 +0000
Message-ID: <134618.rc716474813@nixpkgs.nixlore.dev>
In-Reply-To: <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev> <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#discussion_r716474813
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -155,6 +176,26 @@ in {
> [...]
> +
> +          See section "EnvironmentFile=" in <literal>systemd.exec(5)</literal>
> +          for a syntax reference.
> +
> +          This option can be used to safely include secrets (PSKs, passwords,
> +          etc.) in the <option>networking.wireless.networks</option> option.
> +
> +          For example, if you define your home wifi password as

Can you make this into an `example = ''[...]` and give a literal example of a valid file?
