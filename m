From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Wed, 04 May 2022 13:41:56 +0000
Message-ID: <103909.c1117329601@nixpkgs.nixlore.dev>
In-Reply-To: <103909@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#issuecomment-1117329601
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot the magic one liners to spin qemu minimal systems and I never did it aiming on another arch so this will have to wait until someone who owns an ARM would give it a go. Best I can do is abuse the build server with ``platforms = [ "x86_64-linux" "x86_64-darwin" ];`` and see at least that sticks. I believe ARM has an emulation thing going so maybe they'll be able to use it like or something... IDK.
