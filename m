From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manylinux: use libxcrypt for libcrypt.so.1
Date: Thu, 01 Dec 2022 14:34:32 +0000
Message-ID: <203464.c1333859143@nixpkgs.nixlore.dev>
In-Reply-To: <203464@nixpkgs.nixlore.dev>
References: <203464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203464#issuecomment-1333859143
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is that our glibc does not provide libcrypt.so anymore. We migrated to libxcrypt.
