From: "hhoeflin" <hhoeflin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage deletes base image's /bin directory
Date: Sun, 29 Aug 2021 17:00:48 +0000
Message-ID: <110696.c907827810@nixpkgs.nixlore.dev>
In-Reply-To: <110696@nixpkgs.nixlore.dev>
References: <110696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110696#issuecomment-907827810
X-GitHub-Login: hhoeflin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am running into a similar problem. As I don't have sudo rights on the machine where I want to build these, I wanted to avoid the "runAsRoot" part. It would be very helpful if it was possible to tell the buildImage to link the binaries to a different location other than "/bin". Is this an option?

Thanks
