From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix does not understand powershellgallery.com API
Date: Thu, 15 Sep 2022 21:45:38 +0000
Message-ID: <190202.c1248665163@nixpkgs.nixlore.dev>
In-Reply-To: <190202@nixpkgs.nixlore.dev>
References: <190202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190202#issuecomment-1248665163
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting the problem and following up with a fix! It's much appreciated.

I do agree that `nuget-to-nix` in its current state is a big fragile with the amount of regex it contains. It makes adding support for APIs like these more painful than it needs to be, and as you said error messages are worse than they need to be.
