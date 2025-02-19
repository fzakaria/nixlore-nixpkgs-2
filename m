From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qtct` is generally poorly supported by NixOS/HM
Date: Wed, 19 Feb 2025 22:38:14 +0000
Message-ID: <260696.c2669919820@nixpkgs.nixlore.dev>
In-Reply-To: <260696@nixpkgs.nixlore.dev>
References: <260696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260696#issuecomment-2669919820
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to revive this issue for the purpose of plasma6. With this [PR](https://github.com/nix-community/home-manager/pull/6493) it is going to be a similar case to the one discussed in this issue and since most involved maintainers are already part of the discussion in this issue I post here to continue this discussion or as a reminder to close this issue.

In short:
plasma6 uses different packages to manage the qt theme. Home-manager has a fix, NixOS doesn't, and for a good theming experience setting both to the same theme is crucial. I advocate to add a `qt.platformTheme` `"kde6"` for NixOS as well.

@thiagokokada @romildo
