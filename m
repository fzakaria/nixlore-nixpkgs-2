From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: add jmespath by default
Date: Tue, 17 May 2022 20:34:41 +0000
Message-ID: <173364.rc875239918@nixpkgs.nixlore.dev>
In-Reply-To: <173364.patch.c9d7e1665f68@nixpkgs.nixlore.dev>
References: <173364@nixpkgs.nixlore.dev> <173364.patch.c9d7e1665f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173364#discussion_r875239918
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
> @@ -53,6 +54,7 @@ buildPythonPackage {
>      ttp
>      xmltodict
>      # ansible.windows
> +    jmespath

So not part of an ansible collection? Because it surely doesn't fit directly below `# ansible.windows`. If we accept dependencies for community collections then it should be below `# community.general`.
