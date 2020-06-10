From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: network manager broken
Date: Wed, 10 Jun 2020 13:33:55 +0000
Message-ID: <90015.c642012908@nixpkgs.nixlore.dev>
In-Reply-To: <90015@nixpkgs.nixlore.dev>
References: <90015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90015#issuecomment-642012908
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, pushed dc318b393feb004890c18a6683fe66af25a54ad2 and 9b47854f24b5235a7ed300c4039793875eb807ad, which should fix that. We might need to apply similar fixes to other VPN plug-ins.
