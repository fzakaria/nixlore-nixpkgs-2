From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Sat, 18 Feb 2023 21:10:27 +0000
Message-ID: <201780.rc1111111727@nixpkgs.nixlore.dev>
In-Reply-To: <201780.patch.bdb0566f8b78@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.patch.bdb0566f8b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1111111727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -0,0 +1,96 @@
> [...]
> +      default = "error";
> +      description = lib.mdDoc "Log level";
> +    };
> +  } // (
> +    lib.listToAttrs (
> +      map (
> +        opt: lib.nameValuePair opt (options.services.nextcloud.config.${opt} // {
> +          default = config.services.nextcloud.config.${opt};

```
options-docbook.xml> Traceback (most recent call last):
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 153, in _render_option
options-docbook.xml>     return RenderedOption(option['loc'], self._convert_one(option))
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 134, in _convert_one
options-docbook.xml>     blocks.append(self._render_code(option, 'default'))
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 201, in _render_code
options-docbook.xml>     return super()._render_code(option, key)
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 109, in _render_code
options-docbook.xml>     raise Exception(f"{key} has unrecognized type", option[key])
options-docbook.xml> Exception: ('default has unrecognized type', {'_type': 'mdDoc', 'text': 'config.services.nextcloud.config.dbhost'})
options-docbook.xml>
options-docbook.xml> The above exception was the direct cause of the following exception:
options-docbook.xml>
options-docbook.xml> Traceback (most recent call last):
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/__init__.py", line 47, in main
options-docbook.xml>     options.run_cli(args)
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 440, in run_cli
options-docbook.xml>     _run_cli_db(args)
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 417, in _run_cli_db
options-docbook.xml>     md.add_options(json.load(f))
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 159, in add_options
options-docbook.xml>     self._options[name] = self._render_option(name, option)
options-docbook.xml>   File "/nix/store/r78nya57w1id5fdsyrxrp3j6mw6cd9f0-nixos-render-docs-0.0/lib/python3.10/site-packages/nixos_render_docs/options.py", line 155, in _render_option
options-docbook.xml>     raise Exception(f"Failed to render option {name}") from e
options-docbook.xml> Exception: Failed to render option services.nextcloud.notify_push.dbhost
```
