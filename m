From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable/master. CA cert error
Date: Thu, 08 Jun 2023 04:37:19 +0000
Message-ID: <236561.c1581879353@nixpkgs.nixlore.dev>
In-Reply-To: <236561@nixpkgs.nixlore.dev>
References: <236561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236561#issuecomment-1581879353
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a workaround

```
 programs.steam = {
    enable = true;
    package = with pkgs; steam.override { extraPkgs = pkgs: [ attr ]; };
  };
```
