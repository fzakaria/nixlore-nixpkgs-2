From: "heavyrain266" <heavyrain266@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: river isn't reproducible, and possibly everything that uses zig
Date: Sun, 16 May 2021 11:13:25 +0000
Message-ID: <123187.c841802730@nixpkgs.nixlore.dev>
In-Reply-To: <123187@nixpkgs.nixlore.dev>
References: <123187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123187#issuecomment-841802730
X-GitHub-Login: heavyrain266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one person on NixOS discord server suggested one simple solution. To eleminate problems like this, user will build river on own hardware, this will prevent problems like this to happen as pointed above Zig takes everything from host e.g libc, ABI, cpu architecture so building it on user's hardware will use those attrinutes according to their hardware, ABI amd libc. Building river doesn't take more then 20s at least on my old 2 core CPU and I don't think bulding it locally is big problem
