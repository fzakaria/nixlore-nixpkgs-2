From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 08:30:15 +0000
Message-ID: <160346.rc1384546002@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1384546002
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -0,0 +1,37 @@
> [...]
> +## buildCustomComponent
> +
> +Custom components should be packaged using the `buildCustomComponent`
> +function, that is provided by `home-assistant`. It builds upon
> +`buildPythonPackage` but uses a custom install and check phase.
> +
> +Python runtime dependencies that the component requires go into
> +`propagatedBuildInputs`.

does that mean my package should have `python3` as an input/parameter to get `python3.pkgs.mydependency`, or is there a way to get 'the python used by homeassistant'?
