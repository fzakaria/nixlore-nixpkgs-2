From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 116.0.3-1 -> 117.0.1-1
Date: Fri, 22 Sep 2023 01:52:28 +0000
Message-ID: <255216.c1730678364@nixpkgs.nixlore.dev>
In-Reply-To: <255216@nixpkgs.nixlore.dev>
References: <255216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255216#issuecomment-1730678364
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The settings submodule was removed. It contained the `policies.json` file, that was passed into the wrapper.

https://gitlab.com/librewolf-community/browser/source/-/commit/1403fa021d7e0c6b41432db73232ffac1f155c2d

@squalus Can you take a look?
