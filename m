From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Wed, 08 Nov 2023 09:27:16 +0000
Message-ID: <160346.rc1386265718@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1386265718
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -0,0 +1,57 @@
> [...]
> +## Manifest check
> +
> +The `buildHomeAssistantComponent` builder uses a hook to check whether
> +the dependencies specified in the `manifest.json` are present and
> +inside the specified version range.
> +
> +There shouldn't be a need to disable this hook, but you can set
> +`dontCheckManifest` to `true` in the derivation do to that.

```suggestion
`dontCheckManifest` to `true` in the derivation to do that.
```
