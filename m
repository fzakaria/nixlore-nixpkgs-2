From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Sun, 02 Oct 2022 15:36:44 +0000
Message-ID: <185866.c1264671346@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1264671346
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds without error, and the version string becomes `0.4.0-devel3+` without git.

The empty hash is unexpected. This has been *just unchecked*, but I'll make it an explicit build error in the next push to the master (cf [`d3a33afd`](https://gitlab.com/akinomyoga/ble.sh/-/commit/d3a33afdfbb1fca6686330c7b336ec7e7d399a62) in the `dev` branch). Also, the commit will drop the build dependency on `contrib/.git`.
