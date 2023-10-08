From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.live-bootstrap: add helper for fetching useful files
Date: Sun, 08 Oct 2023 23:15:12 +0000
Message-ID: <234468.c1752188516@nixpkgs.nixlore.dev>
In-Reply-To: <234468@nixpkgs.nixlore.dev>
References: <234468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234468#issuecomment-1752188516
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm so sorry the code is good but I'm not convinced this is a necessary abstraction to add for the small amount of live-bootstrap patches we use. I love the intention and effort put into the UX but I don't think it's the right fit for the size of the problem :'(

I think this would have been a great UX for `bootstrap-sources` if we didn't have the `make-bootstrap-sources`-in-cache solution
