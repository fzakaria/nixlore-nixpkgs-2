From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Mon, 24 Apr 2023 03:47:03 +0000
Message-ID: <227057.c1519343170@nixpkgs.nixlore.dev>
In-Reply-To: <227057@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#issuecomment-1519343170
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great find, @NickCao!! That also explains the `substituteStream(): WARNING: pattern 'default-toolset = darwin' doesn't match anything in file 'src/build-system.jam'` in the OfBorg logs. I didn't know about the boost-build derivation.

Should I change the `default-toolset` substitute only applied when `lib.optionalString stdenv.isDarwin` while I'm at it?
