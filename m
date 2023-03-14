From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In some cases, enabling networkd will break in-initrd network
Date: Tue, 14 Mar 2023 03:55:33 +0000
Message-ID: <157034.c1467315351@nixpkgs.nixlore.dev>
In-Reply-To: <157034@nixpkgs.nixlore.dev>
References: <157034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157034#issuecomment-1467315351
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, fwiw, you would be able to share networkd config between stage 1 and stage 2 with #169116. Although scripted initrd probably _should_ have a knob for configuring which interfaces to set up, I don't know if we should bother when #169116 will let you just use networkd.
