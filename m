From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.8.15 -> 0.9.0
Date: Thu, 22 Apr 2021 15:23:31 +0000
Message-ID: <120210.c824938774@nixpkgs.nixlore.dev>
In-Reply-To: <120210@nixpkgs.nixlore.dev>
References: <120210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120210#issuecomment-824938774
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Removed `fetchpatch` from inputs. 
* Some substitutes are still needed. Trying to remove them one-by-one would actually lead to a more complex code.
* `util-linux` most likely belongs into `buildInputs` here.
