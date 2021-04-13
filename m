From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Tue, 13 Apr 2021 00:53:04 +0000
Message-ID: <119058.rc612049622@nixpkgs.nixlore.dev>
In-Reply-To: <119058.patch.767cc9fa4dfd@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.patch.767cc9fa4dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r612049622
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/kime.nix b/nixos/modules/i18n/input-method/kime.nix
> @@ -0,0 +1,49 @@
> [...]
> +in
> +{
> +  options = {
> +    i18n.inputMethod.kime = {
> +      config = mkOption {
> +        type = yamlFormat.type;
> +        default = { };
> +        example = literalExample ''

I haven't used foreign input methods in a **long** time so my memory is rusty... What is the minimum configuration required here to make `kime` work? Would leaving this empty be enough? The documentation suggests it is... but I just wanted to confirm.
