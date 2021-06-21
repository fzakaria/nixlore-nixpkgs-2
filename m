From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Mon, 21 Jun 2021 16:00:03 +0000
Message-ID: <118340.c865153280@nixpkgs.nixlore.dev>
In-Reply-To: <118340@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#issuecomment-865153280
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> QMK CLI is a tool that implements this workflow. Packaging `qmk_firmware` would not be so useful in this regard, it was not made to be distributed as an opaque binary file.

I understand that. I am saying that there may be no point in packaging `qmk_cli` within `nixpkgs` _either_, as it would be easier to have it packaged within the existing `qmk_firmware`'s `shell.nix`, and is relatively useless outside of the repository, especially as it seems the dependencies of the firmware repository and the cli seem to be kept pretty well in sync.
