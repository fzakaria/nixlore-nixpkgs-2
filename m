From: "toelke" <toelke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: fix broken interpreter after recent update
Date: Tue, 17 Jan 2023 07:37:06 +0000
Message-ID: <209844.c1384948147@nixpkgs.nixlore.dev>
In-Reply-To: <209844@nixpkgs.nixlore.dev>
References: <209844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209844#issuecomment-1384948147
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be a different problem than the one I fixed in this PR:

`[2904161:0115/203658.856659:FATAL:gpu_data_manager_impl_private.cc(448)] GPU process isn't usable. Goodbye.`

Does it display anything at all? Does `gitkraken --disable-gpu` work?
