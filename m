From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Tue, 29 Aug 2023 20:48:52 +0000
Message-ID: <241692.c1698108946@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1698108946
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A jobset makes sense. I’ve been trying to proactively address problems, but there’s only so much I can do building locally, and having the jobset would give visibility to the things being fixed.

I’d really hate for this to slip past 23.11. I’ve been working on it since May, and it would be great to make some progress on getting things fixed and this merged. Things are starting to have problems with the current stdenv and clang. I’m aware of three (darktable, Wine, and ladybird), but there are probably others. Getting Darwin on a regular update cycle for clang would help alleviate these problems in the long run (which is what the stdenv rework is meant to do).

Now if only clang could avoid annoyingly breaking changes in new releases ….
