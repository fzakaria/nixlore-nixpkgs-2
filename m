From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: upgrade aarch64-linux default from 9 to 11
Date: Sat, 22 Oct 2022 20:20:51 +0000
Message-ID: <167726.c1287904412@nixpkgs.nixlore.dev>
In-Reply-To: <167726@nixpkgs.nixlore.dev>
References: <167726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167726#issuecomment-1287904412
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building `protobuf`, but I didn't get there due to failing tests in `dejagnu`.
- as seen in references, `protobuf` was one of packages where the issue was manifesting
- I used the shared `aarch64.nixos.community` machine; binaries should remain there for some time
