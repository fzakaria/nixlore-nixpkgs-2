From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/docker: wait for docker service
Date: Fri, 15 Jan 2021 13:48:00 +0000
Message-ID: <109418.c760951734@nixpkgs.nixlore.dev>
In-Reply-To: <109418@nixpkgs.nixlore.dev>
References: <109418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109418#issuecomment-760951734
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The explanation for why #108960 broke the tests sounds plausible, but now i'm confused as to whether socket activation for the docker daemon is a thing currently, since the module has this line:

```
    (mkRemovedOptionModule ["virtualisation" "docker" "socketActivation"] "This option was removed in favor of starting docker at boot")
```
