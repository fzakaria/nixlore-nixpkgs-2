From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Fri, 15 Oct 2021 13:17:01 +0000
Message-ID: <126990.c944291708@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-944291708
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I think I addressed all of your comments. Regarding devendoring, I'm not sure if it makes sense here as dependencies in git submodules are patched so they have to be built anyway. We could look into that in the next releases.
