From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bladerf fails to build
Date: Wed, 06 Jan 2021 16:50:45 +0000
Message-ID: <108585.c755421763@nixpkgs.nixlore.dev>
In-Reply-To: <108585@nixpkgs.nixlore.dev>
References: <108585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108585#issuecomment-755421763
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh nice, this has already been fixed in upstream master (in 163425d48a3b7d8c100d7295220d3648c050d0dd from last May to be precise), but there isn't yet a new release containing a fix. I'll prepare a pull request cherrypicking this patch. Be aware though that I cannot test libbladeRF (in fact I don't even know what it is about :-)).
