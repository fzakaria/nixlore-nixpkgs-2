From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 19:45:06 +0000
Message-ID: <245005.r1787584588@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#pullrequestreview-1787584588
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Had to enable the user socket manually after switch (a general NixOS issue I believe) and explicitly declare the XR runtime but was then able to run `xrgears`:

    XR_RUNTIME_JSON=/run/current-system/sw/share/openxr/1/openxr_monado.json xrgears

A few nits, questions and remarks.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
