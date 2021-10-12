From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2021.10.2 -> 2021.10.4
Date: Tue, 12 Oct 2021 18:06:52 +0000
Message-ID: <141263.c941248847@nixpkgs.nixlore.dev>
In-Reply-To: <141263@nixpkgs.nixlore.dev>
References: <141263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141263#issuecomment-941248847
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed by downgrading pyhaversion to 21.10.0.

This make sense as [21.10.0](https://github.com/home-assistant/core/blob/dev/homeassistant/components/version/manifest.json#L6) is used by `dev` and `2021.10.4`.
