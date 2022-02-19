From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Sat, 19 Feb 2022 21:43:48 +0000
Message-ID: <159546.r887969087@nixpkgs.nixlore.dev>
In-Reply-To: <159546@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#pullrequestreview-887969087
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From the tracking issue:

> ☝🏻 seems to work only if `services.pipewire.systemWide = false;` otherwise it spits:
> 
> ```
> feb 19 08:50:47 nixps systemd[1]: wireplumber.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
> ```

This seems like something that should be kept in working state.
