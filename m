From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 5.3.1 -> 6.0.0
Date: Tue, 03 Jan 2023 11:03:41 +0000
Message-ID: <207041.c1369638131@nixpkgs.nixlore.dev>
In-Reply-To: <207041@nixpkgs.nixlore.dev>
References: <207041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207041#issuecomment-1369638131
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything in particular holding up this PR? We use Nix for a lot of things upstream at the SILE project and our [next release milestone](https://github.com/sile-typesetter/sile/milestone/44) supporting variable fonts is a bit held up because we can't run CI tests remotely or rebuild our website examples easily without Nix support for HarfBuzz 6!

Also as a point of reference as an avid Arch Linux user I can report that the entire distro switched to 6.x pretty painlessly. There is no known breakage moving up from older releases.
