From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.10.0 -> 0.10.1
Date: Mon, 25 Apr 2022 11:05:40 +0000
Message-ID: <162289.c1108424709@nixpkgs.nixlore.dev>
In-Reply-To: <162289@nixpkgs.nixlore.dev>
References: <162289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162289#issuecomment-1108424709
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems to have magically solved itself, on nixpkgs [ff9efb0](https://github.com/NixOS/nixpkgs/commit/ff9efb0724de5ae0f9db9df2debefced7eb1571d)

i went looking there and cannot make sense of why that commit fixes alacritty. the only potentially semantic difference i see in it is a reording in `postFixup`; could that be it? :thinking: 

FWIW, i went back to using alacritty from 21.11 (9887f024766aa27704d1f89f623efd1d063da92a) instead of unstable, and there the issue is also not present.
