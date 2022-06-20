From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firmware for Realtek RTL8761BU bluetooth chip
Date: Mon, 20 Jun 2022 01:50:36 +0000
Message-ID: <178284.c1159880634@nixpkgs.nixlore.dev>
In-Reply-To: <178284@nixpkgs.nixlore.dev>
References: <178284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178284#issuecomment-1159880634
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind - I had forgotten `hardware.enableRedistributableFirmware = true;` in my config. It works!
