From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't compress by ZSTD on 32-bit
Date: Sat, 03 Apr 2021 09:17:08 +0000
Message-ID: <118386.c812838983@nixpkgs.nixlore.dev>
In-Reply-To: <118386@nixpkgs.nixlore.dev>
References: <118386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118386#issuecomment-812838983
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 on second thought, using `buildPlatform` instead of `hostPlatform` might be closer to the failing condition.
