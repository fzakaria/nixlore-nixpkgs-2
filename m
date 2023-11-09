From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Thu, 09 Nov 2023 13:54:43 +0000
Message-ID: <160346.rc1388035820@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc1386534550@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc1386534550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1388035820
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -0,0 +1,57 @@
> +# Packaging guidelines
> +
> +## buildHomeAssistantComponent

I don't yet know enough components to make a proper decision on whether a build phase is commonly needed or not. I feel like this is something we might want to reevaluate as we go.
