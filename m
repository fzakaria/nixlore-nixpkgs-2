From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: allow splitting entries to xbootldr part
Date: Mon, 02 Oct 2023 05:33:59 +0000
Message-ID: <226692.c1742421803@nixpkgs.nixlore.dev>
In-Reply-To: <226692@nixpkgs.nixlore.dev>
References: <226692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226692#issuecomment-1742421803
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess one other noteworthy thing is that `extraFiles` and `extraEntries` probably should be adapted to copy to the XBOOTLDR instead of the ESP.

As a future a note, a good followup PR would be one that enables copying drivers to the `$esp/EFI/systemd/drivers/` to support more file system types for XBOOTLDR (and whatever else drivers can do), along with packaging `efifs` for FS driver implementations.
