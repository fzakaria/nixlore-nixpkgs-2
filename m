From: "adolfogc" <adolfogc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Got confused and thought this was only a library. Created a Pull Request to avoid further confusion.
Date: Wed, 04 Oct 2023 19:33:38 +0000
Message-ID: <258981.c1747514836@nixpkgs.nixlore.dev>
In-Reply-To: <258981@nixpkgs.nixlore.dev>
References: <258981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258981#issuecomment-1747514836
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

`qrencode` is the utility bundled with the source distribution of the library, and by default it is also built:

https://github.com/fukuchi/libqrencode/blob/715e29fd4cd71b6e452ae0f4e36d917b43122ce8/CMakeLists.txt#L5

If this is not desirable, then, the corresponding build option needs to be disabled.
