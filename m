From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD random video crash
Date: Tue, 17 Aug 2021 16:33:00 +0000
Message-ID: <126771.c900449363@nixpkgs.nixlore.dev>
In-Reply-To: <126771@nixpkgs.nixlore.dev>
References: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771#issuecomment-900449363
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help here. I had this same issue, with the difference that it only happened rarely and no garbage fill - just a freeze. I updated and hopefully no more freezes.

I was surprised to learn that these proprietary binary blobs are needed to talk to the device, instead of needing just the open-source amdgpu driver. I had thought that if there is any firmware under the driver at all, it would be hardcoded to the device and not updateable by the computer.
