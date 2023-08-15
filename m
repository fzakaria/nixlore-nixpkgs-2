From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Tue, 15 Aug 2023 22:53:04 +0000
Message-ID: <169447.c1679730746@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1679730746
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Compression tools are working
- Launches on Sway
- Compression tools not in /bin

I decided against patching the source code. There are so many variables to determine the compression tool paths and then they get used soo may times. It all seems so convoluted… I couldn't even get it to print some path for debugging.
