From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaniko: restrict platform to linux
Date: Thu, 23 Feb 2023 14:28:09 +0000
Message-ID: <217850.r1311428701@nixpkgs.nixlore.dev>
In-Reply-To: <217850@nixpkgs.nixlore.dev>
References: <217850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217850#pullrequestreview-1311428701
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Is it also worth mentioning that kaniko is not meant to be ran as-is on the host & should really be ran within a container?

https://github.com/GoogleContainerTools/kaniko#running-kaniko

Also happy to maintain this with you if you'd like

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
