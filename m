From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Thu, 09 Feb 2023 06:43:27 +0000
Message-ID: <215450.c1423713076@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1423713076
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to make nix use the [Microsoft `playwright` github repo](https://github.com/microsoft/playwright) to install directly onto NixOS?
I think the current version of playwright on nix is the Python wrapped version?
Not sure though... but I think playwright should be a standalone package in Nix (and a separate one for python as a a `Python3Package`) 
The `playwright` package shouldn't depend on Python, it is the other way around. (I believe)
![image](https://user-images.githubusercontent.com/85082674/217740265-7f43e3a1-c3c4-4aa0-80dc-5fa68fccd259.png)
