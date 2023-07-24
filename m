From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add package option
Date: Mon, 24 Jul 2023 16:34:25 +0000
Message-ID: <219700.c1648242755@nixpkgs.nixlore.dev>
In-Reply-To: <219700@nixpkgs.nixlore.dev>
References: <219700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219700#issuecomment-1648242755
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have an overlay, you're re-evaluating nixpkgs, which is a *much* more expensive operation than having one additional option. If the argument is to not add more options to NixOS for the sake of performance, we might as well stop adding new modules entirely. Package options are a great addition for people who want to get rid of overlays.
