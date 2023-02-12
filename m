From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Sun, 12 Feb 2023 21:48:52 +0000
Message-ID: <214799.c1427140951@nixpkgs.nixlore.dev>
In-Reply-To: <214799@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#issuecomment-1427140951
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DorZion worked for me too -- thanks. I had also hoped that adding `vulkan-loader` explicitly to `runtimeDependencies` would sort it out, but didn't probably for the same reason that `patchelf` didn't.

Agree it seems like not the best practice, but not sure what else try. I went ahead and made the change and will remove the draft flag. 

Thanks again.
