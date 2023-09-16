From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `libsForQt5.qt5.qtimageformats`: add dependencies `jasper`, `libmng`, and `libwebp`
Date: Sat, 16 Sep 2023 07:04:57 +0000
Message-ID: <255044.r1629918694@nixpkgs.nixlore.dev>
In-Reply-To: <255044@nixpkgs.nixlore.dev>
References: <255044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255044#pullrequestreview-1629918694
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Log looks good, indicating unvendoring of libwebp (a security fix ATM).  This PR is exactly what we do in the qt6 version already, too.  I built several reverse dependencies on x86_64 NixOS.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
