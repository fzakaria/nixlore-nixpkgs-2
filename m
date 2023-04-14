From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to Runpaths
Date: Fri, 14 Apr 2023 10:30:22 +0000
Message-ID: <226038.c1508297800@nixpkgs.nixlore.dev>
In-Reply-To: <226038@nixpkgs.nixlore.dev>
References: <226038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226038#issuecomment-1508297800
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And more on the feature creep, another feature I still crave for is being able to pass an attrset with the extra needed/extra runpaths to a derivation. Sort of

Not sure why you would want that ? As assertions to ensure that autopatchelf did work as intended ? Or as an advanced api to autoPatchelf for extra dlopen dependencies ?

Do not get me wrong, more features can be a good thing, I just like to have a clear use-case with them.
