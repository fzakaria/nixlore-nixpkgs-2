From: "grsnl" <grsnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils postFixup is non-portable
Date: Tue, 17 Nov 2020 15:57:29 +0000
Message-ID: <103978.c729023811@nixpkgs.nixlore.dev>
In-Reply-To: <103978@nixpkgs.nixlore.dev>
References: <103978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103978#issuecomment-729023811
X-GitHub-Login: grsnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should have been more clear. I was brief to avoid disrupting my flow at the time too much. It looks like using the shared library extension variable will at least reference files that exist. I don't quite understand the reason for the fixup. I don't know enough about the relationship between the binutils, libbfd, and libopcodes packages in this case. Sometimes darwin does need some special handling because of the way install names are embedded into libraries and programs that link against them. With a bit of explanation of the reasons behind the fixup, I could help figure out the right solution for darwin.
