From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: fix aarch64 build
Date: Tue, 16 Feb 2021 02:24:16 +0000
Message-ID: <113250.c779540313@nixpkgs.nixlore.dev>
In-Reply-To: <113250@nixpkgs.nixlore.dev>
References: <113250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113250#issuecomment-779540313
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg says that it builds on aarch64 but the tests fails because redfish in `filesInstalledToEtc` in `passthru` needs to be conditional as well.
