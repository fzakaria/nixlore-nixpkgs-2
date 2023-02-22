From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark: Cannot compile plugins due to incorrect PACKAGE_PREFIX_DIR in WiresharkConfig.cmake
Date: Wed, 22 Feb 2023 23:49:39 +0000
Message-ID: <216698.c1441014343@nixpkgs.nixlore.dev>
In-Reply-To: <216698@nixpkgs.nixlore.dev>
References: <216698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216698#issuecomment-1441014343
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpelz @bjornfor 

Should the cmake fixup pass take care of this? I notice that it's disabled for the package. My PR gets me around one error but I have a different one with epan.
