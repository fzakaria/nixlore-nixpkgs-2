From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libyamlcpp: 0.6.3 -> 0.7.0
Date: Tue, 07 Sep 2021 19:51:26 +0000
Message-ID: <133921.c914580914@nixpkgs.nixlore.dev>
In-Reply-To: <133921@nixpkgs.nixlore.dev>
References: <133921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133921#issuecomment-914580914
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some internal builds that are now breaking with linker errors due to https://github.com/jbeder/yaml-cpp/issues/774, which landed in the 0.7.0 release; I've had to patch back to 0.6.3 in the meantime.

@lopsided98 I expect you'll hit this with rviz and possibly others.
