From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tutanota
Date: Thu, 07 Oct 2021 20:30:12 +0000
Message-ID: <131829.c938132910@nixpkgs.nixlore.dev>
In-Reply-To: <131829@nixpkgs.nixlore.dev>
References: <131829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131829#issuecomment-938132910
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to keep the discussion here, so I have been trying to build the tar (which in summary, is the AppImage but unpacked) and the source.
- The AppImage url unfortunately does not point to any version, so in case of an update, someone must update the URL on the `default.nix` file and create an overlay if it's urgent.
- I was kind of able to handle the source, but the main problem is that node2nix needs to support NodeJS 16, and currently it supports until version 14. So that's a hard constraint, it seems.
- As said before, the tar is the AppImage but not packed, and the huge advantage is that the URL to download contains the version, so in case of a change, there wouldn't be any problems downloading it. Now, I'm having the issue of not being able to identify a library, even though I am specifying it on my `buildInputs`. Gonna throw the question on the Discourse today, max this weekend.
