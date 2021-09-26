From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sun, 26 Sep 2021 11:22:06 +0000
Message-ID: <134618.rc716188619@nixpkgs.nixlore.dev>
In-Reply-To: <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev> <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#discussion_r716188619
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -155,6 +176,26 @@ in {
> [...]
> +          for a syntax reference.
> +
> +          This option can be used to safely include secrets (PSKs, passwords,
> +          etc.) in the <option>networking.wireless.networks</option> option.
> +
> +          For example, if you define your home wifi password as
> +          <literal>PSK_HOME=mypassword</literal>, you can then refer to it with
> +          the special syntax <literal>@MY_PASSWORD@</literal> in the value of

```suggestion
          the special syntax <literal>@PSK_HOME@</literal> in the value of
```
