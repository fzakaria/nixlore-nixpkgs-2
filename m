From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib Qt backend does not work on Wayland
Date: Thu, 10 Feb 2022 20:30:44 +0000
Message-ID: <158806.c1035474482@nixpkgs.nixlore.dev>
In-Reply-To: <158806@nixpkgs.nixlore.dev>
References: <158806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158806#issuecomment-1035474482
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the problem is there is currently no way to propagate variables from python packages to the interpreter wrapper.

A quick solution was https://github.com/NixOS/nixpkgs/pull/83321, but it was scrapped by @FRidh who later proposed https://github.com/NixOS/nixpkgs/pull/102949, now stalled.

Basically everything is waiting for a unified `makeWrapper` interface, which is never coming for some reason.
