From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: fix typo in PM assert
Date: Wed, 13 Oct 2021 16:48:53 +0000
Message-ID: <141528.c942496720@nixpkgs.nixlore.dev>
In-Reply-To: <141528@nixpkgs.nixlore.dev>
References: <141528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141528#issuecomment-942496720
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns so after reviewing Nvidia's documentation on the two features [¹](https://http.download.nvidia.com/XFree86/Linux-x86_64/470.74/README/powermanagement.html) [²](https://http.download.nvidia.com/XFree86/Linux-x86_64/470.74/README/dynamicpowermanagement.html), and reviewing the module itself, the two options should be able to function independant of each other.
