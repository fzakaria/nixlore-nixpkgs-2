From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: 0.3.36 -> 0.3.38
Date: Thu, 30 Sep 2021 16:40:51 +0000
Message-ID: <139451.c931486848@nixpkgs.nixlore.dev>
In-Reply-To: <139451@nixpkgs.nixlore.dev>
References: <139451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139451#issuecomment-931486848
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason readline doesn't seem to install a `.pc` file so it doesn't actually get picked up by meson? This causes pw-cli to not be built.
