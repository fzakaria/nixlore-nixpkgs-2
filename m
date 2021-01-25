From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pifi: init at 0.4.11
Date: Mon, 25 Jan 2021 20:34:10 +0000
Message-ID: <110814.rc564024775@nixpkgs.nixlore.dev>
In-Reply-To: <110814.patch.b8a347db93fc@nixpkgs.nixlore.dev>
References: <110814@nixpkgs.nixlore.dev> <110814.patch.b8a347db93fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110814#discussion_r564024775
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pifi/default.nix b/pkgs/applications/audio/pifi/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  inherit ruby;
> +  # expects Gemfile, Gemfile.lock and gemset.nix in the same directory
> +  gemdir = ./.;
> +
> +  meta = with lib; {
> +    description = "MPD web client to listen to radio, written in React and Sinatra.";
> +    homepage = "https://github.com/rccavalcanti/pifi-radio";
> +    license = with licenses; gpl3;

The license is [GPLv3](https://github.com/rccavalcanti/pifi-radio/blob/master/pifi.gemspec#L7) only.

```suggestion
    license = with licenses; gpl3Only;
```
