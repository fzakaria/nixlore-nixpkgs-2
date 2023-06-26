From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.10.8 -> 0.10.9
Date: Mon, 26 Jun 2023 20:55:30 +0000
Message-ID: <239083.c1608242963@nixpkgs.nixlore.dev>
In-Reply-To: <239083@nixpkgs.nixlore.dev>
References: <239083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239083#issuecomment-1608242963
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That last push was a rebase for https://github.com/NixOS/nixpkgs/commit/109633bef055415528456848bbbe93fdfdfb73ba and I made the patch from #239681 a revert patch of the commit that broke it (which was itself a revert, instead of the original commit that got reverted), to make it clearer what is going on with that
