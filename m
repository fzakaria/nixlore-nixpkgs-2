From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Sun, 05 Mar 2023 05:07:47 +0000
Message-ID: <217084.c1454992186@nixpkgs.nixlore.dev>
In-Reply-To: <217084@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1454992186
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't yet have an fully-formed opinion on this, but some thoughts

- Rust is the best candidate for something like this.
- We can take a smaller step by updating the FOD hashes and leaving the Cargo.lock vendoring to be done over time or at a later time.
- The size increase is significant, and while less for Rust that it might be for other languages, where do we draw the line? What is the policy?
- How does this affect the ability for people to learn what is best-practice for Rust packaging?
- What kind of mismatches can this cause?
- How does this affect contributions?
- Documentation of this being the Nixpkgs approach.
