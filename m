From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Wed, 05 Oct 2022 09:50:02 +0000
Message-ID: <193216.c1268206620@nixpkgs.nixlore.dev>
In-Reply-To: <193216@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#issuecomment-1268206620
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @aanderse, I didn't know `types.path` checks for `null` and that `types.enum` exists, that's much cleaner than what I was doing.

I've addressed most point aside from the user creation, which I think is necessary since the user has to manage their validator files permissions and for that a static user is necessary, so we can't use the `DynamicUser` option like some services.
