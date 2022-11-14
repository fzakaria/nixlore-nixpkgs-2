From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qgis fails to build with "error: 'QVariant sipQgsSettingsEntryColor::convertToVariant(const QVariant&) const' marked 'override', but does not override" and other errors
Date: Mon, 14 Nov 2022 23:48:57 +0000
Message-ID: <196432.c1314560492@nixpkgs.nixlore.dev>
In-Reply-To: <196432@nixpkgs.nixlore.dev>
References: <196432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196432#issuecomment-1314560492
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to bump sip, since that is something we will have to do eventually. We should fall back on reverting the other two commits only if that doesn't work out.
