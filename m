From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {citra,duckstation}: Cubeb audio backend doesn't work on SDL interface
Date: Mon, 02 May 2022 16:06:21 +0000
Message-ID: <171173.c1115072476@nixpkgs.nixlore.dev>
In-Reply-To: <171173@nixpkgs.nixlore.dev>
References: <171173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171173#issuecomment-1115072476
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LD_LIBRARY_PATH` likely needs to be populated. libcubeb is also used in Firefox and you can see an example of populating `LD_LIBRARY_PATH` in the wrapper.
