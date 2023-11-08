From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Wed, 08 Nov 2023 12:23:59 +0000
Message-ID: <160346.rc1386534550@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1386534550
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -0,0 +1,57 @@
> +# Packaging guidelines
> +
> +## buildHomeAssistantComponent

In the prometheus-sensor component, you specify `dontBuild = true` as an argument to this function. Is it expected that most components will do so? Could you add a note here when we would need to and when we would not need to pass `dontBuild = true;`, or if it is expected for most packages, should we add it as a default?
