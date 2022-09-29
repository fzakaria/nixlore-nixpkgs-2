From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Thu, 29 Sep 2022 19:05:09 +0000
Message-ID: <193033.c1262698084@nixpkgs.nixlore.dev>
In-Reply-To: <193033@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#issuecomment-1262698084
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.gnu.org/software/bash/manual/bash.html#Filename-Expansion
https://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html#tag_18_13_03

It's supposed to be ordered, however, I think we'll need to set LC_COLLATE (or LC_ALL) for it to be safe.  I can make that change, or switch it back to using `sort`.  Whatever you prefer.
