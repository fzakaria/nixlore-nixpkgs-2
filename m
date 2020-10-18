From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Sun, 18 Oct 2020 11:21:17 +0000
Message-ID: <99685.r511134494@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#pullrequestreview-511134494
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite a big change and still trying to understand it. There are a few things i noticed:
* The top-level attribute: `gnuradio-with-packages` is gone now. I think it should be an alias pointing to gnuradio3_7.
* I tried `gnuradio3_7`: the source plugins `rtlsdr-source`, `osmosdr-source`, `limesdr-sink` are gone now. Shouldn't they be in there?
EDIT: i just noticed  `extraPackages` is still empty. Can you please add all the plugins?  
* We should not forget to put an entry in the release notes later.
