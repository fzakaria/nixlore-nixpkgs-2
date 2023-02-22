From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init 8.8.0; rewrite to assist maintainability
Date: Wed, 22 Feb 2023 17:52:05 +0000
Message-ID: <217363.r1309820479@nixpkgs.nixlore.dev>
In-Reply-To: <217363@nixpkgs.nixlore.dev>
References: <217363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217363#pullrequestreview-1309820479
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for contributing @ConnorBaker ! Overall I feel that this is a step forward. However, why use json instead of Nix for the releases info?

Also IIRC I originally wrote cudnn such that it had version constraints for each package like this, but we got rid of it at some point. I don't recall exactly why... I do remember there being a point where one of the CUDA releases required a cuDNN but there was no compatible version in the official table. Other distros were just winging it with whatever latest cudnn was and I think we ended up doing the same. I'm not opposed to this design, but might be worth checking the history to see why it was removed before.
