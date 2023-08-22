From: "kkimdev" <kkimdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Tue, 22 Aug 2023 14:58:40 +0000
Message-ID: <99280.c1688358166@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1688358166
X-GitHub-Login: kkimdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, what would be the full install command with `nix profile install... ` ?  I tried the following and failed miserably

```bash
$ nix profile install (nixpkgs#google-cloud-sdk.withExtraComponents [pkgs.google-cloud-sdk.components.cloud-build-local])
-bash: syntax error near unexpected token `('
```
