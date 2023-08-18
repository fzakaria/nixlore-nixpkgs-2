From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long boot with devices with ":" in path
Date: Fri, 18 Aug 2023 07:56:24 +0000
Message-ID: <249836.c1683517514@nixpkgs.nixlore.dev>
In-Reply-To: <249836@nixpkgs.nixlore.dev>
References: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836#issuecomment-1683517514
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura it seems like you're describing a different issue with bcachefs and multiple devices separated by `:`. This bug, as far as I understand, is about non-bcachefs block device paths that contain `:` incidentally (not as a multi-device delimiter). I'd suggest filing a separate issue for your problem.
