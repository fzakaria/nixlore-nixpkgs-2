From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: unbreak darwin
Date: Tue, 09 May 2023 04:55:55 +0000
Message-ID: <230794.c1539404463@nixpkgs.nixlore.dev>
In-Reply-To: <230794@nixpkgs.nixlore.dev>
References: <230794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230794#issuecomment-1539404463
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your pull request. I will have a look later. Please append a build log and the output of flashrom using your programmer.

Could you also test it also with the flashrom-stable package? It's a fork of flashrom aiming better stability and reliability. You will have to run it with root privileges since I still need to add a proper NixOS module and udev rules.
