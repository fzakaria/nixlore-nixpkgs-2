From: "agrathwohl" <agrathwohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc3-plugins: init at 3.11.1
Date: Thu, 16 Dec 2021 23:09:26 +0000
Message-ID: <142626.c996263800@nixpkgs.nixlore.dev>
In-Reply-To: <142626@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626#issuecomment-996263800
X-GitHub-Login: agrathwohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @JeffreyBenjaminBrown, I have been lurking around this PR since you first submitted it, and am very appreciative of your efforts to bring this essential SC3 package to NixOS!

After taking a look at your `default.nix` for sc3-plugins again recently, I noticed that you [disable support for Supernova](https://github.com/JeffreyBenjaminBrown/nixpkgs/blob/ea717c7b8f9ff2fbc1e10e73684d25ab1850bd06/pkgs/development/libraries/sc3-plugins/default.nix#L38) in the cmake flags. Is there an explicit need to do this to make the package work correct? I ask because the `supercollider` package on NixOS works great with Supernova, which I use almost exclusively on SC3 now. Might there be a way to enable/disable supernova support?

Though I am new to the NixOS world, I would be happy to take a stab at contributing a solution, but first wanted to check in and make sure this wouldn't counteract your efforts in any way. Thanks again for doing the hard work that I failed to do successfully!
