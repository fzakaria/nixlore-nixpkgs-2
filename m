From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Wed, 14 Apr 2021 16:42:08 +0000
Message-ID: <119433.c819660945@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-819660945
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant source code:

https://github.com/flatpak/flatpak/blob/3ebf371fc281da37c2814bfd7f9d899156eff660/common/flatpak-run.c#L1903-L1911

The directory can be overridden using a configure flag:

https://github.com/flatpak/flatpak/blob/19b11ade739d0e27cfaf0a72090773a6ca196055/configure.ac#L144
