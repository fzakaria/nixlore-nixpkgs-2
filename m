From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 0.7.3 -> 2.1.8
Date: Wed, 04 Jan 2023 14:32:02 +0000
Message-ID: <208949.c1371002974@nixpkgs.nixlore.dev>
In-Reply-To: <208949@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949#issuecomment-1371002974
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please write about how to test this package? Is this supposed to work on Wayland as well?

It is supposed to work on wayland. If you use flakes, I would suggest pulling the branch in as an input and making an overlay or just pulling the package out of the set. Then you could have a small config in your $CONFIG/espanso folder, which would be picked up by the service. This should also be able to build on MacOS, though I have not been able to test it.
