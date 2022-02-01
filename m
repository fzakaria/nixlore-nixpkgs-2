From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: use resholvePackage
Date: Tue, 01 Feb 2022 19:58:04 +0000
Message-ID: <157645.c1027230943@nixpkgs.nixlore.dev>
In-Reply-To: <157645@nixpkgs.nixlore.dev>
References: <157645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157645#issuecomment-1027230943
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Okay. Yes, then it would be necessary to extend the resolution to include whatever paths are mentioned in `sharnessExtensions`. As you can see from the `extensions` Attribute, each extension is exactly one shell script. Its name is a key in the attrset `sharnessExtensions`! So, it may be different from the file name in the store path itself, which is the value.
