From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roc Toolkit
Date: Fri, 24 Sep 2021 16:40:38 +0000
Message-ID: <129567.c926771523@nixpkgs.nixlore.dev>
In-Reply-To: <129567@nixpkgs.nixlore.dev>
References: <129567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129567#issuecomment-926771523
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I was able to successfully use the `roc-sink` and `roc-source` modules. I will follow up with a PR for enabling roc in pipewire as soon as https://github.com/NixOS/nixpkgs/pull/139054 lands.

One annoyance I am running into is the fact that the modules are constantly using network bandwidth even when I’m not sending any sound, but there’s probably some settings I can tweak. So far I’ve only used the config example from the [docs](https://docs.pipewire.org/page_module_roc_sink.html).
