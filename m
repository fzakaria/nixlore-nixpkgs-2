From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Thu, 03 Mar 2022 07:51:41 +0000
Message-ID: <162548.c1057770423@nixpkgs.nixlore.dev>
In-Reply-To: <162548@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#issuecomment-1057770423
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conceptually this is the right thing to do and brings Dotnet packaging closer to Golang/Rust packaging where we just commit `cargoSha256`/`vendorSha256` respectively. 👍

I am unable to review/test the code change for now, though.
