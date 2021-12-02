From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/specialisation: Rephrase in terms of extendModules, noUserModules
Date: Thu, 02 Dec 2021 13:22:46 +0000
Message-ID: <144094.c984623393@nixpkgs.nixlore.dev>
In-Reply-To: <144094@nixpkgs.nixlore.dev>
References: <144094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144094#issuecomment-984623393
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't build my config which uses specialisations and I think it's after this change went in.

https://gist.github.com/TransLunarInjection/0121aa404aab1786cd2a347d2b80380e - full error trace

```
error: attribute 'baseModules' missing ...
while evaluating the module argument `baseModules' in "/nix/store/cvcnw3lnf3p76dd697l84qvyj5srql4k-source/nixos/modules/misc/documentation.nix":
```
