From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calls
Date: Sun, 13 Dec 2026 19:11:09 +0000
Message-ID: <601968.c7678507995@nixpkgs.nixlore.dev>
In-Reply-To: <601968@nixpkgs.nixlore.dev>
References: <601968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601968#issuecomment-7678507995
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, sorry for the noise. This is specific to my setup: I build aarch64-linux on an x86_64 host through QEMU.
And I did not check the Hydra logs, as I found a failing build ^^
Closing; I'll disable the check phase locally for emulated builds.
