From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amfora: 1.6.0 -> 1.7.2
Date: Tue, 12 Jan 2021 10:13:34 +0000
Message-ID: <107884.c758553109@nixpkgs.nixlore.dev>
In-Reply-To: <107884@nixpkgs.nixlore.dev>
References: <107884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107884#issuecomment-758553109
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@freezeboy Could you please:
* remove `doCheck = false;`, since all tests passed successfully
* fix `postInstall = ''` to `postInstall = lib.optionalString (!stdenv.isDarwin) ''`
