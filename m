From: "haenoe" <haenoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add labels option
Date: Sun, 08 Oct 2023 10:42:41 +0000
Message-ID: <259240.c1751994392@nixpkgs.nixlore.dev>
In-Reply-To: <259240@nixpkgs.nixlore.dev>
References: <259240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259240#issuecomment-1751994392
X-GitHub-Login: haenoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, this also makes the implementation more straightforward. Sure you now have to duplicate the keys, but maybe that is more intuitive anyways since that is the way that you'd have to specify the tags in a `docker-compose.yml` anyways.

So hopefully this implementation is all right!
Let me know if there is anything I have overlooked or anything that I can additionally do!

(And I finally got a real test working ^^')
