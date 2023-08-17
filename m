From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Thu, 17 Aug 2023 07:51:43 +0000
Message-ID: <242943.c1681808891@nixpkgs.nixlore.dev>
In-Reply-To: <242943@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#issuecomment-1681808891
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @magnouvean have you tried playing any mp4 audio files with this (file extension is usually `.m4a`)? g4music was getting stuck on them at the 0:00 timestamp marker -- until i added `gst-plugins-bad` to `buildInputs` and now they play fine.
> 
> grepping `audio/mp4` (mime type) in gstreamer codebase hints those indeed don't have support in base or good. not really familiar with the packaging idioms around gstreamer stuff though.

I did forget to test files other than mp3 @uninsane, so this doesn't suprise me. I think I'll add a seperate pr seeing as this is already merged, and I'll make sure to double check some other filetypes as well to ensure they're all good!
