From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianoteq.{stage-trial,standard-trial,stage-6,stage-7}: init at 7.3.0
Date: Mon, 05 Jul 2021 12:35:30 +0000
Message-ID: <91254.c874078735@nixpkgs.nixlore.dev>
In-Reply-To: <91254@nixpkgs.nixlore.dev>
References: <91254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91254#issuecomment-874078735
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch actually there's a problem with the package. Right now it wraps the `.so` file, so it doesn't work as a VST plugin, only as an app. Also, VST and LV2 plugins should be installed under `/lib/vst` and `/lib/lv2` , but right now they go into `/bin`.
