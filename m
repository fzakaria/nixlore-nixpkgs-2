From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Tue, 04 Aug 2020 07:18:19 +0000
Message-ID: <94444.c668425960@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-668425960
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we merge #94532 to master and immediately do the rebuild in staging?  Or some other suggestion?

By the rebuild I mean using the newest patchelf for all `mesa` attribute, so `.drivers` override isn't there to complicate the situation.
