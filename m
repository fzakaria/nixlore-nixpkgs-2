From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Sun, 03 Oct 2021 21:18:19 +0000
Message-ID: <140257.rc720908748@nixpkgs.nixlore.dev>
In-Reply-To: <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r720908748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/ignore-LegalNoticeFilePlugin.patch b/pkgs/development/compilers/openjdk/ignore-LegalNoticeFilePlugin.patch
> @@ -0,0 +1,32 @@
> [...]
> +-                        entry.path() + " contain different content");
> +-                }
> +-            }
> ++            //     if (ores.isPresent()) {
> ++            //         throw new PluginException(ores.get().path() + " " +
> ++            //             entry.path() + " contain different content");
> ++            //     }
> ++            // }

```suggestion
```
