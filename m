From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Tue, 01 Aug 2023 20:42:46 +0000
Message-ID: <242091.c1661063741@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1661063741
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried rebuilding today and having the same issue. Looks like blackmagic moved back to the sw.blackmagicdesign.com host and have blocked sw.cloud.blackmagicdesign.com. Maybe we should just remove the host header entirely from the curl command? If we are having hashed outputs verified, then it wouldnt matter which host it comes from?
