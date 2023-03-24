From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psautohint: Disable flaky test_hashmap_old_version test
Date: Fri, 24 Mar 2023 13:04:00 +0000
Message-ID: <222731.c1482764595@nixpkgs.nixlore.dev>
In-Reply-To: <222731@nixpkgs.nixlore.dev>
References: <222731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222731#issuecomment-1482764595
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update with more information: It seems it's [a known issue](https://github.com/adobe-type-tools/afdko/issues/1678) in the upstream, so if nixpkgs is using the setup.py to pull in pytest-randomly, then this is going to be a consistant problem with this package. So I also disabled another test that the issue mentions as flaky
