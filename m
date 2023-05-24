From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: include desktop entry
Date: Wed, 24 May 2023 01:27:02 +0000
Message-ID: <233693.c1560333117@nixpkgs.nixlore.dev>
In-Reply-To: <233693@nixpkgs.nixlore.dev>
References: <233693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233693#issuecomment-1560333117
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first thing I did was look at the 86Box CMake project files, but I didn't immediately notice anything. Then again, I have to admit that I'm absolutely terrible at CMake, so that might not mean a whole lot.

It's possible that it's simply not included in the CMake project. From what I can see, they basically only support building a *.deb package and AppImage releases. The .deb package includes additional tooling to integrate the desktop file and icons.
