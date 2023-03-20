From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods-bin: init at 2022.12
Date: Mon, 20 Mar 2023 21:06:37 +0000
Message-ID: <222210.c1476935057@nixpkgs.nixlore.dev>
In-Reply-To: <222210@nixpkgs.nixlore.dev>
References: <222210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222210#issuecomment-1476935057
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, confirmed sound workaround:

```sh
nix shell .#alsa-oss -c aoss nix shell '.?ref=wegank/rigsofrods-bin#rigsofrods-bin' -c RoR
```
