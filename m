From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-gtk: fixup build on darwin
Date: Mon, 09 May 2022 12:43:54 +0000
Message-ID: <172138.c1121051476@nixpkgs.nixlore.dev>
In-Reply-To: <172138@nixpkgs.nixlore.dev>
References: <172138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172138#issuecomment-1121051476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I retried torrent functionality now on x86_64-linux, and that seems good.  I wonder if this brokenness is even related to any recent change (like now when it stopped building on darwin).

EDIT: well yes, it logs some "CRITICAL" lines from glib/gtk, but it all seems to still work.
