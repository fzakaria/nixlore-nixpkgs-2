From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.27-14840-842edbcbe -> 0.0.28-15372-38a5313ed
Date: Fri, 21 Jul 2023 16:48:55 +0000
Message-ID: <244501.rc1270885726@nixpkgs.nixlore.dev>
In-Reply-To: <244501.patch.be13164faf1e@nixpkgs.nixlore.dev>
References: <244501@nixpkgs.nixlore.dev> <244501.patch.be13164faf1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244501#discussion_r1270885726
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
> @@ -1,24 +1,16 @@
> [...]
> -    repo = "ittapi";
> -    rev = "v3.18.12";
> -    sha256 = "0c3g30rj1y8fbd2q4kwlpg1jdy02z4w5ryhj3yr9051pdnf4kndz";
> -  };
> +  rpcs3GitVersion = "15368-a0297933c";
> +  rpcs3Version = "0.0.28-15368-a0297933c";
> +  rpcs3Revision = "a0297933cef41adf85cbb9b2abe8d481d50cccef";
> +  rpcs3Sha256 = "14k7dla6m7238kvxddvvw2f17gbg2pw0rf7d8xlz6ph95i1dlcsg";

```suggestion
  rpcs3Hash = "14k7dla6m7238kvxddvvw2f17gbg2pw0rf7d8xlz6ph95i1dlcsg";
```
