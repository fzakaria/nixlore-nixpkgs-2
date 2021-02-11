From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Thu, 11 Feb 2021 19:55:40 +0000
Message-ID: <107933.c777750433@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-777750433
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there anything I can do to help bring this about?

Yea, try to validate that common scenarios work as intended. If you're using `nixpkgs-update` you can do `nixpkgs-review pr 107933` and use the ruby from that shell to see if everything is working. However, appears that something is not right from the tests
