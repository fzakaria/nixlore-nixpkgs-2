From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends: fails to find any scanners
Date: Thu, 06 Apr 2023 15:46:39 +0000
Message-ID: <224569.c1499275991@nixpkgs.nixlore.dev>
In-Reply-To: <224569@nixpkgs.nixlore.dev>
References: <224569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224569#issuecomment-1499275991
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue as well. `scanimage -L` doesn't find anything, but `sane-find-scanner` find it like this: `found possible USB scanner (vendor=0x04a9 [Canon], product=0x174a [MG6100 series]) at libusb:002:002`
