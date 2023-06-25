From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: implement systemd.network-wait-online.ignore option
Date: Sun, 25 Jun 2023 00:28:14 +0000
Message-ID: <238939.c1605792334@nixpkgs.nixlore.dev>
In-Reply-To: <238939@nixpkgs.nixlore.dev>
References: <238939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238939#issuecomment-1605792334
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find this a little odd. We don't enable the `wait-online` service unless explicitly configured by the user; so this isn't solving a general problem. When the user enables `wait-online`, it's because they want its behavior. So ignoring that behavior some of the time seems odd to me. I mean it is just an additional flag to the program, so maybe we just shouldn't judge users on the matter, but that doesn't make it any less odd to me
