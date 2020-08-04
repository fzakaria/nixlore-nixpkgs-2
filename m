From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: 3.34.1 -> 3.36.3
Date: Tue, 04 Aug 2020 13:35:59 +0000
Message-ID: <94656.c668600774@nixpkgs.nixlore.dev>
In-Reply-To: <94656@nixpkgs.nixlore.dev>
References: <94656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94656#issuecomment-668600774
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the [other changes](https://gitlab.gnome.org/GNOME/gdm/-/compare/3.34.1...3.36.3), it might be nice to add `keyutils` dependency if it enables to [reuse the LUKS password](https://gitlab.gnome.org/Dudemanguy/gdm/-/commit/31ed6f2b3f1ab45ae07aad41c13a51ba91fd159d). @hedning might know better if the VT changes affect us.
