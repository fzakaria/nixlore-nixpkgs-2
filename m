From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS issue prevent apps to connect anymore
Date: Wed, 29 Jul 2020 10:14:27 +0000
Message-ID: <93955.c665575225@nixpkgs.nixlore.dev>
In-Reply-To: <93955@nixpkgs.nixlore.dev>
References: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-665575225
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So much for "NSS 3.54 shared libraries are backward compatible with all older NSS 3.x shared libraries. A program linked with older NSS 3.x shared libraries will work with NSS 3.54 shared libraries without recompiling or relinking. Furthermore, applications that restrict their use of NSS APIs to the functions listed in NSS Public Functions will remain compatible with future versions of the NSS shared libraries."

I guess maybe all of this stuff isn't "restricting their use of NSS APIs to the functions listed in NSS Public Functions".

We can switch the default to 3.44.x, but I'm not sure if that will be supported after Firefox ESR 68 is EOL, which will be in a month iirc.
