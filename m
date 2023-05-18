From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: init at unstable-2023-05-17
Date: Thu, 18 May 2023 18:44:33 +0000
Message-ID: <232471.c1553481540@nixpkgs.nixlore.dev>
In-Reply-To: <232471@nixpkgs.nixlore.dev>
References: <232471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232471#issuecomment-1553481540
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @figsoda. I appreciate the replies and agree @thoughtpolice that using the toolchain that buck2 authors require is a requirement. I'll look into what you've shared.

Speaking of which, hello @thoughtpolice! Thanks again for the work you've done with [buck2-nix](https://github.com/thoughtpolice/buck2-nix). I don't want to stray too far off topic because this is nixpkgs PR, so I may follow up in your repository or the [facebook/buck2](https://github.com/facebook/buck2) repository as needed.

Agreed on the use of `RUSTC_BOOTSTRAP` and (I'll reiterate) the requirement of the toolchain. I think shifting to contributing to the upstream flake is a good idea. The nightly hack is not only undesired, but also untenable. I think we are all aligned here.

I'll follow your tracking issue and can also help with the flake too. Thanks for posting that! 

_As an aside, [reindeer](https://github.com/facebookincubator/reindeer) is built on stable Rust, so I will likely post a similar PR to this one here. I believe we will not run into the same issue there._

As a result of all of this discussion, I am going to close this PR. I think a draft would drift quickly due to both buck2 and nix/nixpkgs itself moving quickly, and since closed PRs are indexable, we should be good should/once the opportunity arises to add buck2. Thank you both!
