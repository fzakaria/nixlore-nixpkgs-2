From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-init.service: error while merging configuration due to api key reset
Date: Wed, 11 Oct 2023 21:55:10 +0000
Message-ID: <260262.c1758603015@nixpkgs.nixlore.dev>
In-Reply-To: <260262@nixpkgs.nixlore.dev>
References: <260262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260262#issuecomment-1758603015
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I managed to fix the test, regarding checking that the script indeed deletes devices that need to be deleted. I haven't shared it in #260306, because I use there private (sort-of) syncthing's devices' IDs I took from my personal configuration. I'm still looking for a way to generate valid dummy devices IDs. My help request is at syncthing's forum:

https://forum.syncthing.net/t/how-to-generate-dummy-device-ids/20927

I also applied a better version of your patch to the (currently draft) #260306. I plan to add many more devices to that test, and maybe do the same for folders. Then I'll also test issue https://github.com/NixOS/nixpkgs/issues/259256 . In the meantime, I'm waiting for a dummy device ID generator.
