From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Sun, 09 Jan 2022 13:27:49 +0000
Message-ID: <145824.c1008298315@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-1008298315
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that fix was wrong, https://github.com/NixOS/nixpkgs/pull/153501 does fix it but looks like backport failed so someone will need to do it manually.
