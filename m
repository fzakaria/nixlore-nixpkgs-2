From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breitbandmessung build fails due to missing command: autoPatchelfFile
Date: Mon, 28 Mar 2022 14:40:05 +0000
Message-ID: <166086.c1080740705@nixpkgs.nixlore.dev>
In-Reply-To: <166086@nixpkgs.nixlore.dev>
References: <166086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166086#issuecomment-1080740705
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yes, it seemed to me that it was only intended as an internal function for autoPachelf inner loop. Obviously, with bash nothing is really "internal". I think that you should be able to use autoPachelf for the same goal. Let me have a second look at it.
