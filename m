From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroc-mcpp: decouple from original mcpp
Date: Sat, 03 Oct 2020 12:14:56 +0000
Message-ID: <99017.c703094233@nixpkgs.nixlore.dev>
In-Reply-To: <99017@nixpkgs.nixlore.dev>
References: <99017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99017#issuecomment-703094233
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the security patch is already applied on the fork. See

- https://github.com/zeroc-ice/mcpp/blob/65b088cc7802d0fd46838f5b94fd319d71d56dcd/support.c#L168
- https://github.com/zeroc-ice/mcpp/blob/65b088cc7802d0fd46838f5b94fd319d71d56dcd/support.c#L1125

I do think it's relevant for mumble (which is currently broken).
